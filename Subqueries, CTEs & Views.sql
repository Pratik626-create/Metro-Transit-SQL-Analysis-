USE metro_transit_full;

-- Q19. Find all bookings made by the passenger named 'Nisha Singh'.
SELECT *
FROM TicketBookings
WHERE passenger_id = (
    SELECT passenger_id
    FROM Passengers
    WHERE passenger_name = 'Nisha Singh'
);

-- Q20. Find all bookings made on trains belonging to 'Line 3' or 'Line 5'.
SELECT *
FROM TicketBookings
WHERE train_id IN (
    SELECT train_id
    FROM Trains
    WHERE route_line IN ('Line 3', 'Line 5')
);

-- Q21. Using a CTE, find the total fare collected per passenger.
WITH PassengerFare AS (
    SELECT
        passenger_id,
        SUM(fare) AS total_fare
    FROM TicketBookings
    GROUP BY passenger_id
)
SELECT *
FROM PassengerFare;

-- Q22. Using a CTE joined with Passengers, show passenger name alongside their total number of bookings.

WITH PassengerBookings AS (
    SELECT
        passenger_id,
        COUNT(booking_id) AS total_bookings
    FROM TicketBookings
    GROUP BY passenger_id
)
SELECT
    Passengers.passenger_name,
    PassengerBookings.total_bookings
FROM Passengers
JOIN PassengerBookings
ON Passengers.passenger_id = PassengerBookings.passenger_id;

-- Q23. Create a view that shows booking_id, passenger name, train name, and fare for every booking.

CREATE VIEW BookingDetails AS
SELECT
    TicketBookings.booking_id,
    Passengers.passenger_name,
    Trains.train_name,
    TicketBookings.fare
FROM TicketBookings
JOIN Passengers
ON TicketBookings.passenger_id = Passengers.passenger_id
JOIN Trains
ON TicketBookings.train_id = Trains.train_id;
