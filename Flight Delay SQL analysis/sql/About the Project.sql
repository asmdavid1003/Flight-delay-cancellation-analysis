/*
=====================================================
PROJECT: Flight Delay & Cancellation Analysis

AUTHOR: David An

DATE: May 27, 2026

PURPOSE:
This project analyzes airline flight performance data
using SQL to identify delay patterns, cancellation
trends, and operational issues.

OBJECTIVES:
1. Clean and validate imported flight data
2. Investigate missing values
3. Analyze average delays by airline
4. Identify airports with the highest delays
5. Compare delays by time of day
6. Measure cancellation rates
7. Produce summary metrics for stakeholders

TOOLS USED:
- MySQL Workbench
- SQL
- CSV Dataset
- (Optional) Python / Power BI

DATASET COLUMNS:
flight_id            = Unique flight identifier
airline              = Airline name
flight_number        = Flight code
origin               = Departure airport
destination          = Arrival airport
scheduled_departure  = Planned departure time
actual_departure     = Actual departure time
delay_minutes        = Delay duration
canceled             = 0 (No), 1 (Yes)

BUSINESS QUESTION:
What operational factors contribute to delays and
cancellations, and which airlines / airports are
most affected?

=====================================================
*/