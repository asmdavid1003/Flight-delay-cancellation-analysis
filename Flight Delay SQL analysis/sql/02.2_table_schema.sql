/*
STEP 3
DATE: May 27, 2026
Name: David An

PURPOSE:
Check the table structure to make sure all columns
were created correctly before importing the CSV file.

This step verifies:
- Column names
- Data types
- Table structure

WHY THIS MATTERS:
Verifying the schema helps prevent import issues
and ensures the CSV columns map correctly into
the flights table.

SCREENSHOT:
02_table_schema.png
*/

-- Display the structure of the flights table
DESCRIBE flights;