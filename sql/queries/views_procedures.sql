USE HotelManagementSystemDB;


GO
-- This view shows reservations with customer, hotel, and room information.
CREATE VIEW vw_ReservationDetails
AS
SELECT res.reservation_id,
       c.full_name,
       h.hotel_name,
       r.room_number,
       res.check_in,
       res.check_out,
       res.total_amount,
       res.status
FROM   Reservation AS res
       INNER JOIN
       Customer AS c
       ON res.customer_id = c.customer_id
       INNER JOIN
       Room AS r
       ON res.room_id = r.room_id
       INNER JOIN
       RoomType AS rt
       ON r.room_type_id = rt.room_type_id
       INNER JOIN
       Hotel AS h
       ON rt.hotel_id = h.hotel_id;


GO
-- This view lists all rooms with their hotel, room type, price, and status.
CREATE VIEW vw_RoomList
AS
SELECT h.hotel_name,
       r.room_number,
       rt.type_name,
       rt.capacity,
       rt.price_per_night,
       r.status
FROM   Room AS r
       INNER JOIN
       RoomType AS rt
       ON r.room_type_id = rt.room_type_id
       INNER JOIN
       Hotel AS h
       ON rt.hotel_id = h.hotel_id;


GO
-- This view shows the extra services used in each reservation and their costs.
CREATE VIEW vw_ServiceUsageDetails
AS
SELECT su.reservation_id,
       c.full_name,
       s.service_name,
       su.quantity,
       s.price,
       su.quantity * s.price AS total_cost
FROM   ServiceUsage AS su
       INNER JOIN
       Reservation AS res
       ON su.reservation_id = res.reservation_id
       INNER JOIN
       Customer AS c
       ON res.customer_id = c.customer_id
       INNER JOIN
       Service AS s
       ON su.service_id = s.service_id;


GO
-- This procedure creates a reservation if the room is not booked for the given dates.
CREATE PROCEDURE sp_CreateReservation
@customer_id INT, @room_id INT, @check_in DATE, @check_out DATE, @guest_count INT
AS
BEGIN
    IF EXISTS (SELECT *
               FROM   Reservation
               WHERE  room_id = @room_id
                      AND status <> N'Cancelled'
                      AND check_in < @check_out
                      AND check_out > @check_in)
        BEGIN
            PRINT 'Room is already booked for these dates.';
        END
    ELSE
        BEGIN
            DECLARE @price AS DECIMAL (10, 2);
            SELECT @price = rt.price_per_night
            FROM   Room AS r
                   INNER JOIN
                   RoomType AS rt
                   ON r.room_type_id = rt.room_type_id
            WHERE  r.room_id = @room_id;
            INSERT  INTO Reservation (
                customer_id,
                room_id,
                check_in,
                check_out,
                guest_count,
                total_amount
            )
            VALUES                   (@customer_id, @room_id, @check_in, @check_out, @guest_count, DATEDIFF(DAY, @check_in, @check_out) * @price);
        END
END


GO
-- This procedure adds a payment and lists all payments of the reservation.
CREATE PROCEDURE sp_AddPayment
@reservation_id INT, @amount DECIMAL (10, 2), @payment_method NVARCHAR (50)
AS
BEGIN
    INSERT  INTO Payment (
        reservation_id,
        amount,
        payment_method
    )
    VALUES               (@reservation_id, @amount, @payment_method);
    SELECT *
    FROM   Payment
    WHERE  reservation_id = @reservation_id;
END


GO
-- This procedure checks out a reservation and marks the room for cleaning.
CREATE PROCEDURE sp_CheckOut
@reservation_id INT
AS
BEGIN
    UPDATE Reservation
    SET    status = N'Checked-Out'
    WHERE  reservation_id = @reservation_id;
    UPDATE Room
    SET    status = N'Cleaning'
    WHERE  room_id = (SELECT room_id
                      FROM   Reservation
                      WHERE  reservation_id = @reservation_id);
    SELECT res.reservation_id,
           res.status AS reservation_status,
           r.room_number,
           r.status AS room_status
    FROM   Reservation AS res
           INNER JOIN
           Room AS r
           ON res.room_id = r.room_id
    WHERE  res.reservation_id = @reservation_id;
END


GO
-- Examples
SELECT *
FROM   vw_ReservationDetails;

--
SELECT *
FROM   vw_RoomList
WHERE  status = N'Available';

--
SELECT *
FROM   vw_ServiceUsageDetails;

--
EXECUTE sp_CreateReservation 1, 5, '2027-01-10', '2027-01-12', 2;

--
EXECUTE sp_AddPayment 1, 1950, N'Cash';

--
EXECUTE sp_CheckOut 1;