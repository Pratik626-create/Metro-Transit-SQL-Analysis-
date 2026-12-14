SELECT DATABASE();
USE metro_transit_full;
SHOW TABLES;

-- Q5. Find the total number of bookings made in 'Premium' seat class.
SELECT COUNT(*)
FROM TicketBookings
WHERE seat_class = 'Premium';

-- Q6. Find the average fare paid across all bookings.

SELECT AVG(fare)
FROM TicketBookings;

-- Q7. Find the total number of distinct cities passengers come from.

SELECT COUNT(distinct city)
FROM passengers;

-- Q8. Display each station's name in uppercase along with its city.

SELECT UPPER(station_name),city
FROM stations;

-- Q9. Find the length of each passenger's name.

SELECT length(passenger_name)
FROM passengers;
