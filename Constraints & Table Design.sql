use metro_transit_full;
-- Q1. A new booking is inserted with a destination_station_id that does not exist in the Stations table. What happens, and why?
-- ans- The database will reject the INSERT statement and show a foreign key constraint error.

-- Q2. Try inserting a passenger with a duplicate email address. What error do you expect?
-- ans- A UNIQUE constraint error occurs.

-- Q3. Insert a booking without mentioning seat_class. What value does it get automatically?
-- ans- The value will automatically be General as its the default value.

-- Q4. Insert a passenger with age = 2. What happens?
-- ans- MySQL displays a CHECK constraint error, and the record is not inserted.

