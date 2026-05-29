/*
STEP 4
DATE: May 27, 2026
NAME: David An

PURPOSE:
Preview the imported flight dataset after loading
the CSV file into MySQL.

This step validates:
- CSV imported successfully
- Data appears correctly
- Columns mapped properly
- Records are readable

WHY THIS MATTERS:
Data validation ensures the dataset imported
correctly before analysis begins.

SCREENSHOT:
03_data_import.png
*/

-- Preview the first 10 rows from the flights table
SELECT *
FROM flights
LIMIT 10;