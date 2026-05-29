/*
STEP 11
DATE: May 27, 2026
NAME: David An

PURPOSE:
Calculate the cancellation rate for each airline.

This step analyzes:
- Total flights by airline
- Number of canceled flights
- Cancellation percentage by airline

WHY THIS MATTERS:
Cancellation rate helps measure airline reliability
and shows which airlines cancel flights more often.

SCREENSHOT:
10_cancellation_rate.png
*/

-- Calculate cancellation rate by airline
SELECT

    -- Airline name
    airline,

    -- Count all flights for each airline
    COUNT(*) AS total_flights,

    -- Add cancelled values together
    -- Since cancelled is 0 or 1, SUM() counts cancellations
    SUM(CAST(cancelled AS SIGNED)) 
    
    AS cancelled_flights,

    -- Calculate cancellation percentage
    ROUND(SUM(CAST(cancelled AS SIGNED)) * 100.0 / COUNT(*),2)
    
    AS cancel_rate_percent

FROM flights

-- Create one result row per airline
GROUP BY airline

-- Sort highest cancellation rate first
ORDER BY cancel_rate_percent DESC;