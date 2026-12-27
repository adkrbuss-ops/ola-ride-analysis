# Project Report: OLA Ride Bookings Analysis

## 1. Objective
See the [problem statement](problem_statement.md).

## 2. Dataset
`Bookings.csv`: 103,024 rows, 19 columns, 1–31 July 2024. It covers booking status, customer, vehicle type, locations, turnaround times, cancellation and incomplete-ride reasons, booking value, payment method, distance and ratings. Booking IDs are unique. Ratings and payment method are empty for rides that did not succeed.

## 3. Method
The data was analysed with SQL (PostgreSQL syntax) and visualised in a five-page Power BI dashboard.

## 4. SQL results
| # | Question | Result |
|---|---|---|
| 1 | Successful bookings | 63,967 rows |
| 2 | Average distance (successful) | Auto 10.04; all other types 24.88–25.15 |
| 3 | Cancelled by customers | 10,499 |
| 4 | Top customers by rides | One with 5 rides; 26 tied on 4 |
| 5 | Driver cancellations, personal/car issue | 6,542 |
| 6 | Prime Sedan driver rating | Max 5.0, min 3.0 |
| 7 | UPI rides | 25,881 rows |
| 8 | Average customer rating | 3.99–4.01 across types |
| 9 | Successful booking value | ₹35,080,467 |
| 10 | Incomplete rides | 3,926 rows |

For question 4, `LIMIT 5` picks four of the tied customers arbitrarily.

## 5. Dashboard
| Page | Contents |
|---|---|
| Overall | Ride volume, status breakdown, totals |
| Vehicle Type | Booking value and distance by vehicle |
| Revenue | Payment methods, top 5 customers, distance per day |
| Cancellation | Cancellation rate and reasons |
| Ratings | Customer and driver rating averages |

## 6. Notes and limitations
- The Top 5 Customers visual and "Total Booking Value" on the Vehicle Type page include unsuccessful bookings (₹56.53M in total). The ₹35M card counts successful rides only.
- Incomplete rides are recorded with status "Success", so ₹35.08M includes ₹2.25M from them.
- The ratings page shows averages, not a rating distribution.
- One month of data cannot show seasonality. Ratings are spread very evenly, which suggests the data may be synthetic.

See [insights and recommendations](insights.md).
