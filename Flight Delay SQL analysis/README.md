# Flight Delay & Cancellation Analysis

## Project Overview

This project analyzes airline flight performance data
using SQL in MySQL Workbench.

A project I have picked up by techlao from his course

The goal of this project was to identify:
- Airline delay patterns
- Airport delay trends
- Time-based delay behavior
- Flight cancellation rates
- Overall airline performance

---

## Tools Used

- MySQL Workbench
- SQL
- CSV Dataset
- Python (pandas + matplotlib)
- Power BI Dashboard

---

## Dataset Information

The dataset contains 120 flight records with:
- Airline information
- Departure airports
- Destination airports
- Scheduled departure times
- Actual departure times
- Departure delays
- Cancellation status

---

## SQL Concepts Used

This project utilized:

- SELECT statements
- WHERE filtering
- GROUP BY
- ORDER BY
- CASE statements
- Aggregate functions
- AVG()
- COUNT()
- SUM()
- CAST()
- ROUND()

---

## Analysis Performed

### 1. Airline Delay Analysis
Calculated average departure delays by airline.

### 2. Airport Delay Analysis
Identified airports with the highest average delays.

### 3. Time of Day Analysis
Grouped flights into Morning, Afternoon, and Evening
to analyze delay trends.

### 4. Cancellation Analysis
Calculated cancellation totals and cancellation rates
for each airline.

### 5. Final Dashboard Summary
Combined airline performance metrics into one final
summary query.

---

## Key Findings

- Some airlines experienced significantly higher
  average delays than others.

- Delay patterns varied depending on the time of day.

- Certain airports showed consistently higher
  delay averages.

- Cancellation rates differed across airlines.

---

## Data Cleaning Process

To preserve missing values from the CSV file,
all columns were initially imported as VARCHAR.

SQL functions such as:
- CAST()
- CASE
- ROUND()
- AVG()

were later used during analysis to convert text
values into usable numbers and categories.

This process helped prevent data import issues
related to NULL values and blank cells.

---

## Project Structure

```text
Flight_Delay_Project

│── data
│   └── flights_data_100plus.csv

│── sql
│   └── 01_database_setup.sql
│   ├── 02.1_table_schema.sql
│   ├── 02.2_table_schema.sql
│   ├── 03_data_import.sql
│   ├── 04_total_rows.sql
│   ├── 05_missing_data_analysis.sql
│   ├── 06_cancellation_validation.sql
│   ├── 07_airline_delay_analysis.sql
│   ├── 08_airport_delay_analysis.sql
│   ├── 09_time_delay_analysis.sql
│   ├── 10_cancellation_rate.sql
│   ├── 11_final_dashboard.sql
│   └── About the project  

│── screenshots
│   ├── 01_database_setup.png
│   ├── 02.1_table_schema.png
│   │── 02.2_table_schema.png
│   ├── 03.1_data_import.png
│   ├── 03.2_data_import.png
│   ├── 04_total_rows.png
│   ├── 05_missing_data_analysis.png
│   ├── 06_cancellation_validation.png
│   ├── 07_airline_delay_analysis.png
│   ├── 08_airport_delay_analysis.png
│   ├── 09_time_delay_analysis.png
│   ├── 10_cancellation_rate.png
│   └── 11_final_dashboard.png

│── README.md