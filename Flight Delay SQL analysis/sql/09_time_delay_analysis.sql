/*
STEP 10
DATE: May 27, 2026
NAME: David An

PURPOSE:
Analyze departure delays based on time of day.

This step analyzes:
- Morning flight delays
- Afternoon flight delays
- Evening flight delays

WHY THIS MATTERS:
Time-based delay analysis helps identify peak
delay periods and operational congestion patterns
throughout the day.

SCREENSHOT:
09_time_delay_analysis.png
*/
-- Analysze delays by time period
SELECT 
	
    CASE
		-- Morning flights (5am - 11am)
        WHEN HOUR(scheduled_departure)BETWEEN 5 AND 11 THEN 'Morning'
        -- Afternoon flights (12pm - 5pm)
        WHEN HOUR(scheduled_departure) BETWEEN 12 AND 17 THEN 'Afternoon'
        -- Remaning flight moves to "Evening"
        ELSE 'Evening'
	-- Renaming the CASE output column
    END AS time_period,
    -- Round the average delay by 2 decimal places
    -- Calculate average delay
    -- Convert the VARCHAR text into #
    ROUND(AVG(CAST(departure_delay AS SIGNED)), 2) AS avg_delay
FROM flights
-- Exclude canceled flights
WHERE cancelled = '0'
-- Exclude blank delay values
AND departure_delay <> ''
--  Create one group for each time category 
GROUP BY time_period
-- sort from highest to lowest
ORDER BY avg_delay DESC;