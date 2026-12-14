USE metro_transit_full;

-- Q24. Rank all bookings by fare in descending order.

SELECT
    booking_id,
    fare,
    RANK() OVER (ORDER BY fare DESC) AS fare_rank
FROM TicketBookings;

-- Q25. Rank bookings by fare separately within each train.
SELECT
    booking_id,
    train_id,
    fare,
    RANK() OVER (
        PARTITION BY train_id
        ORDER BY fare DESC
    ) AS fare_rank
FROM TicketBookings;

-- Q26. For each passenger's bookings ordered by booking_date, show the previous booking's fare.
SELECT
    passenger_id,
    booking_id,
    booking_date,
    fare,
    LAG(fare) OVER (
        PARTITION BY passenger_id
        ORDER BY booking_date
    ) AS previous_fare
FROM TicketBookings;

-- Q27. Label each booking as 'High Fare' (above 100), 'Medium Fare' (50-100), or 'Low Fare' (below 50).

SELECT
    booking_id,
    fare,
    CASE
        WHEN fare > 100 THEN 'High Fare'
        WHEN fare >= 50 THEN 'Medium Fare'
        ELSE 'Low Fare'
    END AS fare_category
FROM TicketBookings;

-- Q28. Start a transaction, delete a booking, confirm it's gone, then undo the deletion.

SELECT *
FROM TicketBookings
WHERE booking_id = 1;

SHOW TABLE STATUS
WHERE Name = 'TicketBookings';

START TRANSACTION;
DELETE FROM TicketBookings
WHERE booking_id = 1;

SELECT *
FROM TicketBookings
WHERE booking_id = 1;

ROLLBACK;

SELECT *
FROM TicketBookings
WHERE booking_id = 1;



SELECT ENGINE
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = DATABASE()
AND TABLE_NAME = 'TicketBookings';

SELECT COUNT(*) AS total_bookings
FROM TicketBookings;

SELECT
    MIN(booking_id) AS first_id,
    MAX(booking_id) AS last_id,
    COUNT(*) AS total_records
FROM TicketBookings;

SELECT *
FROM TicketBookings
ORDER BY booking_id
LIMIT 5;
-- inserting booking id 1

INSERT INTO TicketBookings
(booking_id, passenger_id, train_id,
 boarding_station_id, destination_station_id,
 booking_date, fare, seat_class, travel_time_minutes)
VALUES
(1, 377, 2, 23, 5, '2026-06-06',
 107.55, 'Premium', 34);
 
 SELECT *
FROM TicketBookings
WHERE booking_id = 1;

SELECT COUNT(*) AS total_bookings
FROM TicketBookings;

-- -- Q29. Create an index to speed up searches that filter bookings by passenger_id.
CREATE INDEX idx_passenger
ON TicketBookings(passenger_id);

-- example search
SELECT *
FROM TicketBookings
WHERE passenger_id = 101;

-- Q30. Rank each passenger's bookings by fare, giving the same rank to equal fares without leaving gaps in the ranking sequence.

SELECT
    passenger_id,
    booking_id,
    fare,
    DENSE_RANK() OVER (
        PARTITION BY passenger_id
        ORDER BY fare DESC
    ) AS fare_rank
FROM TicketBookings;

-- Q31. For each boarding station, rank the bookings made from it by fare, highest first.
SELECT
    boarding_station_id,
    booking_id,
    fare,
    RANK() OVER (
        PARTITION BY boarding_station_id
        ORDER BY fare DESC
    ) AS fare_rank
FROM TicketBookings;

-- Q32. For each passenger's bookings ordered by booking_date, show the next booking's fare next to the current one.

SELECT
    passenger_id,
    booking_id,
    booking_date,
    fare,
    LEAD(fare) OVER (
        PARTITION BY passenger_id
        ORDER BY booking_date
    ) AS next_fare
FROM TicketBookings;

-- Q33. For each train, calculate a running total of fare collected, ordered by booking_date, using only the current and previous row.

SELECT
    train_id,
    booking_id,
    booking_date,
    fare,
    SUM(fare) OVER (
        PARTITION BY train_id
        ORDER BY booking_date
        ROWS BETWEEN 1 PRECEDING AND CURRENT ROW
    ) AS total_fare
FROM TicketBookings;

-- Q34. Create a composite index on boarding_station_id and destination_station_id together, then view all indexes on the TicketBookings table.
 -- create composite index
 CREATE INDEX idx_station_route
ON TicketBookings(boarding_station_id, destination_station_id);

-- display all indexes
SHOW INDEX FROM TicketBookings;