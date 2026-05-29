/*
STEP 6
DATE: May 27, 2026
NAME: David An

PURPOSE:
Identify canceled flights and records with missing
departure information.

This step validates:
- Missing values exist in the dataset
- Canceled flights imported correctly
- Blank fields were preserved properly

WHY THIS MATTERS:
Missing values are common in real-world datasets.
In this project, canceled flights contain missing
departure information which must be identified
before analysis begins.

SCREENSHOT:
05_missing_data_analysis.png
*/

-- Find canceled flights
SELECT *
FROM flights
WHERE cancelled = '1';