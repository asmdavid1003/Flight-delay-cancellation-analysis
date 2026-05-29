/*
STEP 7
DATE: May 27, 2026
NAME: David An

PURPOSE:
Calculate the number of canceled and non-canceled
flights in the dataset.

This step validates:
- Cancellation data imported correctly
- Dataset contains both completed and canceled flights
- Flight status values are usable for analysis

WHY THIS MATTERS:
Understanding cancellation frequency is important
for evaluating airline operational performance and
identifying reliability issues.

SCREENSHOT:
06_cancellation_validation.png
*/

-- Count canceled vs non-canceled flights
SELECT cancelled,

COUNT(*) AS total_flights

FROM flights

GROUP BY cancelled;