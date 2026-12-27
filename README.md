# OLA Ride Bookings Analysis (SQL + Power BI)

Analysis of 103,024 ride bookings from July 2024 to understand booking success, cancellations, revenue and ratings.

## Key numbers
| Metric | Value |
|---|---|
| Total bookings | 103,024 |
| Successful bookings | 63,967 (62.09%) |
| Cancelled by driver or customer | 28,933 (28.08%) |
| Driver not found | 10,124 (9.83%) |
| Booking value (successful) | ₹35.08M |

## Dashboard
### Overall
![Overall dashboard](images/overall.png)
### Vehicle Type
![Vehicle type dashboard](images/vehicle_type.png)
### Revenue
![Revenue dashboard](images/revenue.png)
### Cancellation
![Cancellation dashboard](images/cancellation.png)
### Ratings
![Ratings dashboard](images/ratings.png)

## Tools
PostgreSQL (SQL), Power BI

## Repository structure
```
├── data/        Bookings.csv
├── sql/         ola.sql
├── dashboard/   Power BI file
├── images/      Dashboard screenshots
└── docs/        problem_statement.md, project_report.md, insights.md
```

## How to run
1. In `psql`, run the `CREATE TABLE` statement from `sql/ola.sql`.
2. Import the data from the repository root (the CSV uses day-month-year dates and the text `null`):
```
SET datestyle = 'ISO, DMY';
\copy bookings (booking_datetime, booking_time, booking_id, booking_status, customer_id, vehicle_type, pickup_location, drop_location, v_tat, c_tat, canceled_rides_by_customer, canceled_rides_by_driver, incomplete_rides, incomplete_rides_reason, booking_value, payment_method, ride_distance, driver_ratings, customer_rating) FROM 'data/Bookings.csv' WITH (FORMAT csv, HEADER true, NULL 'null')
```
3. Run the remaining statements in `sql/ola.sql`.

## Documentation
- [Problem statement](docs/problem_statement.md)
- [Project report](docs/project_report.md)
- [Insights and recommendations](docs/insights.md)
