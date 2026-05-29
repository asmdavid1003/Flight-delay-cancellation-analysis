/*
STEP 9
DATE: May 27, 2026
NAME: David An

PURPOSE:
Calculate the average departure delay for each
origin airport.

This step analyzes:
- Airport delay performance
- Average delay duration by airport
- Operational bottlenecks

WHY THIS MATTERS:
Airport delay analysis helps identify which
departure airports experience the highest delays
and may require operational improvements.

SCREENSHOT:
08_airport_delay_analysis.png
*/

-- Calculate average departure delay by origin airport
SELECT

-- Departure airport
origin,

-- Calculate average delay and round to 2 decimals
-- Convert VARCHAR text into numbers
ROUND(AVG(CAST(departure_delay AS SIGNED)),2)

AS avg_delay

FROM flights

-- Exclude canceled flights
WHERE cancelled = '0'

-- Exclude blank delay values
AND departure_delay <> ''

-- Create one group per airport
GROUP BY origin

-- Sort from highest delay to lowest delay
ORDER BY avg_delay DESC;