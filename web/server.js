const express = require('express');
const sql = require('mssql');

const app = express();
app.use(express.json());
app.use(express.static(__dirname + '/public'));

const db = new sql.ConnectionPool({
  server: process.env.DB_SERVER,
  port: Number(process.env.DB_PORT),
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
  database: 'HotelManagementSystemDB',
  options: { trustServerCertificate: true }
});
const ready = db.connect();
ready.catch(err => console.error('Database connection failed:', err.message));

// Every route runs through here so SQL errors reach the page
const handle = fn => async (req, res) => {
  try {
    await ready;
    res.json(await fn(req));
  } catch (err) {
    res.status(400).json({ error: err.message });
  }
};
const query = async text => (await db.request().query(text)).recordset;

// Read
app.get('/api/reservations', handle(() => query('SELECT * FROM vw_ReservationDetails ORDER BY reservation_id DESC')));
app.get('/api/rooms', handle(() => query('SELECT * FROM vw_RoomList')));
app.get('/api/options', handle(async () => ({
  customers: await query('SELECT customer_id AS id, full_name AS name FROM Customer ORDER BY full_name'),
  rooms: await query(`SELECT r.room_id AS id, h.hotel_name + ' - ' + r.room_number AS name, h.hotel_name AS hotel
                      FROM Room AS r
                      INNER JOIN RoomType AS rt ON r.room_type_id = rt.room_type_id
                      INNER JOIN Hotel AS h ON rt.hotel_id = h.hotel_id`)
})));

app.get('/api/payments', handle(() => query(`SELECT p.payment_id, p.reservation_id, h.hotel_name, p.amount, p.payment_method
  FROM Payment AS p
  INNER JOIN Reservation AS res ON p.reservation_id = res.reservation_id
  INNER JOIN Room AS r ON res.room_id = r.room_id
  INNER JOIN RoomType AS rt ON r.room_type_id = rt.room_type_id
  INNER JOIN Hotel AS h ON rt.hotel_id = h.hotel_id
  ORDER BY p.payment_id DESC`)));

// Write (stored procedures)
app.post('/api/reservations', handle(async ({ body }) => {
  const request = db.request()
    .input('customer_id', sql.Int, body.customer_id)
    .input('room_id', sql.Int, body.room_id)
    .input('check_in', sql.Date, body.check_in)
    .input('check_out', sql.Date, body.check_out)
    .input('guest_count', sql.Int, body.guest_count);
  let warning = '';
  request.on('info', info => { warning = info.message; }); // PRINT message
  await request.execute('sp_CreateReservation');
  if (warning) throw new Error(warning);
  return { message: 'Reservation created.' };
}));

app.post('/api/payments', handle(async ({ body }) => {
  await db.request()
    .input('reservation_id', sql.Int, body.reservation_id)
    .input('amount', sql.Decimal(10, 2), body.amount)
    .input('payment_method', sql.NVarChar(50), body.payment_method)
    .execute('sp_AddPayment');
  return { message: 'Payment added.' };
}));

app.post('/api/checkout', handle(async ({ body }) => {
  await db.request()
    .input('reservation_id', sql.Int, body.reservation_id)
    .execute('sp_CheckOut');
  return { message: 'Guest checked out.' };
}));

app.listen(3000, () => console.log('http://localhost:3000'));
