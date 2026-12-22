USE HotelManagementSystemDB;

-- This query lists customer reservations along with hotel, city, room, and room type details sorted by check-in date.
SELECT   c.full_name,
         h.hotel_name,
         l.city,
         r.room_number,
         rt.type_name,
         res.check_in,
         res.check_out,
         res.total_amount,
         res.status
FROM     Reservation AS res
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
         ON rt.hotel_id = h.hotel_id
         INNER JOIN
         Location AS l
         ON h.location_id = l.location_id
ORDER BY res.check_in DESC;

-- This query calculates the total number of reservations and total revenue for each hotel.
SELECT   h.hotel_name,
         l.city,
         COUNT(res.reservation_id) AS reservation_count,
         SUM(res.total_amount) AS total_revenue
FROM     Hotel AS h
         INNER JOIN
         Location AS l
         ON h.location_id = l.location_id
         LEFT OUTER JOIN
         RoomType AS rt
         ON h.hotel_id = rt.hotel_id
         LEFT OUTER JOIN
         Room AS r
         ON rt.room_type_id = r.room_type_id
         LEFT OUTER JOIN
         Reservation AS res
         ON r.room_id = res.room_id
GROUP BY h.hotel_name, l.city
ORDER BY SUM(res.total_amount) DESC;

-- This query shows the total extra service cost for each reservation that used extra hotel services.
SELECT   res.reservation_id,
         c.full_name,
         h.hotel_name,
         SUM(su.quantity) AS total_quantity,
         SUM(su.quantity * s.price) AS total_cost
FROM     ServiceUsage AS su
         INNER JOIN
         Reservation AS res
         ON su.reservation_id = res.reservation_id
         INNER JOIN
         Customer AS c
         ON res.customer_id = c.customer_id
         INNER JOIN
         Service AS s
         ON su.service_id = s.service_id
         INNER JOIN
         Hotel AS h
         ON s.hotel_id = h.hotel_id
GROUP BY res.reservation_id, c.full_name, h.hotel_name
ORDER BY SUM(su.quantity * s.price) DESC;

-- This query counts housekeeping tasks by status for each housekeeping employee.
SELECT   e.full_name,
         h.hotel_name,
         ht.status,
         COUNT(ht.housekeeping_task_id) AS task_count
FROM     Employee AS e
         INNER JOIN
         Hotel AS h
         ON e.hotel_id = h.hotel_id
         LEFT OUTER JOIN
         HousekeepingTask AS ht
         ON e.employee_id = ht.employee_id
WHERE    e.role = N'Housekeeping'
GROUP BY e.full_name, h.hotel_name, ht.status
ORDER BY e.full_name ASC, COUNT(ht.housekeeping_task_id) DESC;

-- This query calculates the average review rating and total review count for each hotel.
SELECT   h.hotel_name,
         COUNT(rev.review_id) AS review_count,
         AVG(rev.overall_rating) AS average_rating
FROM     Review AS rev
         INNER JOIN
         Reservation AS res
         ON rev.reservation_id = res.reservation_id
         INNER JOIN
         Room AS r
         ON res.room_id = r.room_id
         INNER JOIN
         RoomType AS rt
         ON r.room_type_id = rt.room_type_id
         INNER JOIN
         Hotel AS h
         ON rt.hotel_id = h.hotel_id
GROUP BY h.hotel_name
HAVING   COUNT(rev.review_id) >= 1
ORDER BY AVG(rev.overall_rating) DESC;