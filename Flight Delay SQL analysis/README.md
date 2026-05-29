# Flight Delay & Cancellation Analysis

## Project Overview

This project analyzes airline flight performance data using MySQL, Python, and Power BI. The objective was to identify operational trends related to flight delays, airport performance, and cancellations through data analysis and visualization.

The project demonstrates the complete analytics workflow:

* Data import and validation
* SQL analysis and reporting
* Python data visualization
* Power BI dashboard development
* Business insight generation
* GitHub project documentation

---

## Tools Used

### Database & Querying

* MySQL
* MySQL Workbench
* SQL

### Data Analysis & Visualization

* Python
* pandas
* matplotlib

### Business Intelligence

* Power BI

### Version Control & Documentation

* GitHub
* Markdown

---

## Dataset Information

The dataset contains 120 flight records and includes:

* Flight ID
* Airline
* Origin Airport
* Destination Airport
* Scheduled Departure Time
* Actual Departure Time
* Departure Delay
* Cancellation Status

---

## SQL Analysis Performed

### Data Validation

* Verified successful CSV import
* Validated row counts
* Identified missing values
* Verified cancellation records

### Business Analysis

* Average Delay by Airline
* Average Delay by Airport
* Average Delay by Time Period
* Airline Cancellation Rates
* Final Airline Performance Summary

### SQL Concepts Used

* SELECT
* WHERE
* GROUP BY
* ORDER BY
* CASE Statements
* Aggregate Functions
* COUNT()
* SUM()
* AVG()
* CAST()
* ROUND()

---

## Python Visualizations

Python was used to connect directly to MySQL and create analytical visualizations using pandas and matplotlib.

### Visualizations Created

1. Average Delay by Airline
2. Cancellation Rate by Airline
3. Average Delay by Airport
4. Average Delay by Time Period

These visualizations helped transform SQL query results into business-friendly charts.

---

## Power BI Dashboard

A Power BI dashboard was developed to provide an executive-level view of flight operations.

### Dashboard KPIs

* Total Flights
* Average Delay
* Cancelled Flights

### Dashboard Visuals

* Average Delay by Airline
* Average Delay by Airport
* Flight Cancellation Distribution

The dashboard allows users to quickly identify operational trends and compare airline performance.

---

## Key Findings

* Average departure delay across all flights was approximately 28 minutes.
* Certain airlines experienced significantly higher delays than others.
* Airport performance varied considerably across origin locations.
* 11 flights were cancelled within the dataset.
* Delay patterns differed depending on the time of day.

---

## Project Structure

```text
Flight_Delay_Project

│── data
│   └── flights_data_100plus.csv

│── sql
│   ├── 01_database_setup.sql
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

│── python
│   ├── flight_analysis.py
│   ├── cancellation_chart.py
│   ├── airport_delay_chart.py
│   └── time_period_chart.py

│── python_graphics
│   ├── 01_average_delay_by_airline.png
│   ├── 02_cancellation_rate.png
│   ├── 03_airport_delay_analysis.png
│   └── 04_time_period_delay.png

│── python_screenshots
│   ├── 01_python_execution.png
│   ├── 02_python_cancellation_execution.png
│   ├── 03_python_airport_execution.png
│   └── 04_python_time_period_execution.png

│── screenshots
│   ├── 01_database_setup.png
│   ├── 02.1_table_schema.png
│   ├── 02.2_table_schema.png
│   ├── 03.1_data_import.png
│   ├── 03.2_data_import.png
│   ├── 04_total_rows.png
│   ├── 05_missing_data_analysis.png
│   ├── 06_cancellation_validation.png
│   ├── 07_airline_delay_analysis.png
│   ├── 08_airport_delay_analysis.png
│   ├── 09_time_delay_analysis.png
│   ├── 10_cancellation_rate.png
│   ├── 11_final_dashboard.png
│   └── 13_powerbi_dashboard.png

│── Flight_Delay_Dashboard.pbix

│── README.md
```

---

## Skills Demonstrated

* SQL Querying
* Database Design
* Data Cleaning
* Data Validation
* Business Analysis
* Data Visualization
* Python Programming
* Power BI Dashboard Development
* KPI Reporting
* GitHub Documentation

---

## Author

David Sungmin An

Bachelor of Science in Business Computer Information Systems

University of North Texas

May 2026
