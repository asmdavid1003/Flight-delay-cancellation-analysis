/*
STEP 12
DATE: May 27, 2026
NAME: David An

PURPOSE:
Generate a final airline performance dashboard summary.

This step combines:
- Total flights
- Average delay
- Total canceled flights
- Cancellation rate percentage

WHY THIS MATTERS:
This final summary provides a high-level overview
of airline operational performance and allows easy
comparison between airlines.

SCREENSHOT:
11_final_dashboard.png
*/

-- Generate final airline performance summary
SELECT

    -- Airline name
    airline,

    -- Count all flights
    COUNT(*) AS total_flights,

    -- Calculate average delay for non-canceled flights
    ROUND(AVG(
				CASE
                -- Only include active flights
                WHEN cancelled = '0'

                -- Exclude blank delays
                AND departure_delay <> ''

                THEN CAST(departure_delay AS SIGNED)

            END

			),2) 
            
            AS avg_delay,

    -- Count canceled flights
    SUM(CAST(cancelled AS SIGNED)) AS cancelled_flights,

    -- Calculate cancellation percentage
    ROUND(

        SUM(CAST(cancelled AS SIGNED)) * 100.0 / COUNT(*),2)
        
        AS cancel_rate_percent

FROM flights

-- Create one result row per airline
GROUP BY airline

-- Sort highest cancellation rate first
ORDER BY cancel_rate_percent DESC;