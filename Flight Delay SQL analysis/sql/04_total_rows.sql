/*
STEP 5
DATE: May 27, 2026
NAME: David An

PURPOSE:
Count the total number of flight records imported
into the flights table.

This step validates:
- CSV import completed successfully
- All rows were loaded into MySQL
- Dataset is ready for analysis

WHY THIS MATTERS:
Row count validation helps confirm that no records
were lost or skipped during the import process.

SCREENSHOT:
04_total_rows.png
*/

-- Count total rows in the flights table
SELECT COUNT(*) AS total_rows
FROM flights;