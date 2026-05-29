/*
STEP 2
DATE: May 27, 2026
Name: David An

PURPOSE:
Create the flights table that will store the CSV data.

This step defines:
- Column names
- Data types
- Table structure

WHY THIS MATTERS:
Creating the correct table structure ensures the
CSV data imports properly into MySQL and prevents
data type mismatches during analysis.

SCREENSHOT:
02_table_schema.png
*/
-- Table will drop if already exists
DROP TABLE IF EXISTS flights;

CREATE TABLE flights(
    flight_id VARCHAR(20),              -- flight identifier
    airline VARCHAR(100),              	-- airline name
    origin VARCHAR(10),                	-- departure airport
    destination VARCHAR(10),           	-- arrival airport
	scheduled_departure VARCHAR(50),   	-- planned departure
	actual_departure VARCHAR(50),    	-- actual departure
    departure_delay VARCHAR(20),	   	-- delay minutes
	cancelled VARCHAR(20)              	-- 0=no, 1=yes
);