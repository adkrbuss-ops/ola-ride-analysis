CREATE TABLE bookings (
    booking_datetime TIMESTAMP,
    booking_time TIME,
    booking_id VARCHAR(20) PRIMARY KEY,
    booking_status VARCHAR(50),
    customer_id VARCHAR(20),
    vehicle_type VARCHAR(30),
    pickup_location VARCHAR(100),
    drop_location VARCHAR(100),
    v_tat INT,
    c_tat INT,
    canceled_rides_by_customer VARCHAR(150),
    canceled_rides_by_driver VARCHAR(150),
    incomplete_rides VARCHAR(10),
    incomplete_rides_reason VARCHAR(100),
    booking_value NUMERIC(10, 2),
    payment_method VARCHAR(30),
    ride_distance NUMERIC(10, 2),
    driver_ratings NUMERIC(3, 1),
    customer_rating NUMERIC(3, 1),
    extra_col TEXT -- Captures the trailing comma at the end of every row
);

ALTER TABLE bookings DROP COLUMN extra_col;

SELECT * FROM bookings LIMIT 10;



--1. Retrieve all successful bookings:

select * from bookings where booking_status = 'Success';

--2. Find the average ride distance for each vehicle type:

select vehicle_type, avg(ride_distance) as avg_distance from bookings where booking_status = 'Success' group by vehicle_type;

--3. Get the total number of cancelled rides by customers:

select count(*) as total_rides_C_by_C from bookings where booking_status ='Canceled by Customer';

--4. List the top 5 customers who booked the highest number of rides:

select customer_id, count(*) as total_rides_booked from bookings group by customer_id order by total_rides_booked DESC limit(5);

--5. Get the number of rides cancelled by drivers due to personal and car-related issues:

select count(*) as total_rides_C_by_R from bookings where canceled_rides_by_driver = 'Personal & Car related issue';

--6. Find the maximum and minimum driver ratings for Prime Sedan bookings:

select max(driver_ratings) as max_rating, min(driver_ratings) as min_rating from bookings where vehicle_type = 'Prime Sedan';

--7. Retrieve all rides where payment was made using UPI:

select * from bookings where payment_method = 'UPI';

--8. Find the average customer rating per vehicle type:

select vehicle_type, avg(customer_rating) as avg_rating from bookings group by vehicle_type; 

--9. Calculate the total booking value of rides completed successfully:

select sum(booking_value) as total_revenue from bookings where booking_status = 'Success';

--10. List all incomplete rides along with the reason:

select booking_id, incomplete_rides_reason
from bookings
where incomplete_rides = 'Yes';
