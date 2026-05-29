/*
STEP 8
DATE: May 27, 2026
NAME: David An

PURPOSE:
Calculate the average departure delay for each airline.

This step analyzes:
- Airline delay performance
- Average delay duration
- Operational efficiency

WHY THIS MATTERS:
Average delay analysis helps identify which airlines
experience the most delays and may require operational
improvements.

SCREENSHOT:
07_airline_delay_analysis.png
*/

-- Calculate average departure delay by airline
SELECT 
-- airline name
airline,
-- ROUND() limits the result to 2 decimal places
-- AVG() calculates the average delay
-- CAST() converts the VARCHAR into #'s
-- In order for MySQL to perform mathematical calculations 
ROUND(AVG(CAST(departure_delay AS SIGNED)),2) 

AS avg_delay

FROM flights
-- Exclude canceled flights
WHERE cancelled = '0'
-- Exclude blank delay values
AND departure_delay <> ''

-- Group rows by airline
-- Creates one average per airline
GROUP BY airline

ORDER BY avg_delay DESC;