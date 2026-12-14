
USE metro_transit_full;
SELECT DATABASE();
SHOW TABLES;
DESCRIBE TicketBookings;

-- Q10. Find the total number of bookings made in the month of June 2026.

SELECT COUNT(*) AS total_bookings
FROM TicketBookings
WHERE MONTH(booking_date) = 6
AND YEAR(booking_date) = 2026;

-- Q11. Find the day name (Monday, Tuesday, etc.) for each booking_date.
SELECT booking_date,
DAYNAME(booking_date) AS day_name
FROM TicketBookings;

-- Q12. Find how many days ago each booking was made, counting from today.

SELECT booking_id,booking_date,
DATEDIFF(CURDATE(),booking_date) as days_ago
FROM ticketbookings 

-- Q13. Add 30 days to each booking_date to find a hypothetical renewal date.
SELECT
    booking_id,
    booking_date,
    DATE_ADD(booking_date, INTERVAL 30 DAY) AS renewal_date
FROM TicketBookings;

-- 