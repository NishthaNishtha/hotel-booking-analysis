CREATE DATABASE HotelDB;
use hoteldb;

---TOTAL RECORDS (BASIC VALIDATION)
SELECT COUNT(*) AS total_records
FROM hotel_bookings;

---TOP COUNTRIES (DEMAND ANALYSIS)
SELECT TOP 5 country, 
       COUNT(*) AS total_bookings
FROM hotel_bookings
WHERE TRY_CAST(is_canceled AS INT) = 0
  AND country IS NOT NULL
GROUP BY country
ORDER BY total_bookings DESC;

---CANCELLATION RATE BY HOTEL
SELECT hotel,
       COUNT(*) AS total_bookings,
       SUM(TRY_CAST(is_canceled AS INT)) AS canceled,
       (SUM(TRY_CAST(is_canceled AS FLOAT)) * 100.0 / COUNT(*)) AS cancellation_rate
FROM hotel_bookings
GROUP BY hotel;

---CANCELLATION BY CUSTOMER TYPE (SEGMENTATION)
SELECT hotel,
       customer_type,
       COUNT(*) AS total,
       SUM(TRY_CAST(is_canceled AS INT)) AS canceled,
       (SUM(TRY_CAST(is_canceled AS FLOAT)) * 100.0 / COUNT(*)) AS cancel_rate
FROM hotel_bookings
GROUP BY hotel, customer_type
ORDER BY cancel_rate DESC;

---MONTHLY BOOKING TRENDS (SEASONALLITY)
SELECT arrival_date_year,
       arrival_date_month,
       COUNT(*) AS total_bookings
FROM hotel_bookings
GROUP BY arrival_date_year, arrival_date_month
ORDER BY arrival_date_year;

---AVERAGE DAILY RATE (ADR) BY HOTEL
SELECT hotel,
       AVG(TRY_CAST(adr AS FLOAT)) AS avg_price
FROM hotel_bookings
GROUP BY hotel;

---ADR BY MARKET SEGMENT(PRICING STRATEGY)
  SELECT hotel,
       market_segment,
       AVG(TRY_CAST(adr AS FLOAT)) AS avg_price
FROM hotel_bookings
GROUP BY hotel, market_segment
ORDER BY avg_price DESC;   

---REVENUE ANALYSIS(ONLY NON-CANCELED)
SELECT hotel,
       SUM(TRY_CAST(adr AS FLOAT)) AS total_revenue
FROM hotel_bookings
WHERE TRY_CAST(is_canceled AS INT) = 0
GROUP BY hotel;

---AVERAGE STAY DURATION(CUSTOMER BEHAVIOUR)
SELECT hotel,
       AVG(
           TRY_CAST(stays_in_week_nights AS FLOAT) + 
           TRY_CAST(stays_in_weekend_nights AS FLOAT)
       ) AS avg_stay_duration
FROM hotel_bookings
GROUP BY hotel;

---LEAD TIME ANALYSIS (BOOKING BEHAVIOUR)
SELECT 
    AVG(TRY_CAST(lead_time AS FLOAT)) AS avg_lead_time,
    SUM(TRY_CAST(is_canceled AS INT)) AS canceled_bookings
FROM hotel_bookings;

---