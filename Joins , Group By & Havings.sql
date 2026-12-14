USE metro_transit_full;

 -- Q14. List every booking along with the passenger's name and the train name used.
SELECT
    TicketBookings.booking_id,
    Passengers.passenger_name,
    Trains.train_name
FROM TicketBookings
JOIN Passengers
    ON TicketBookings.passenger_id = Passengers.passenger_id
JOIN Trains
    ON TicketBookings.train_id = Trains.train_id;

-- Q15. Find the total number of bookings made for each train.
SELECT
    Trains.train_id,
    Trains.train_name,
    COUNT(TicketBookings.booking_id) AS total_bookings
FROM Trains
JOIN TicketBookings
ON Trains.train_id = TicketBookings.train_id
GROUP BY Trains.train_id, Trains.train_name;

-- Q16. Find trains that have been booked more than 60 times.
SELECT
    Trains.train_name,
    COUNT(TicketBookings.booking_id) AS total_bookings
FROM Trains
JOIN TicketBookings
ON Trains.train_id = TicketBookings.train_id
GROUP BY Trains.train_id, Trains.train_name
HAVING COUNT(TicketBookings.booking_id) > 60;

-- Q17. Find the total fare collected at each boarding station.

SELECT
    Stations.station_name,
    SUM(TicketBookings.fare) AS total_fare
FROM Stations
JOIN TicketBookings
ON Stations.station_id = TicketBookings.boarding_station_id
GROUP BY Stations.station_id, Stations.station_name;

-- Q18. Find stations that have never been used as a boarding station.
SELECT
    Stations.station_id,
    Stations.station_name
FROM Stations
LEFT JOIN TicketBookings
ON Stations.station_id = TicketBookings.boarding_station_id
WHERE TicketBookings.booking_id IS NULL;



 