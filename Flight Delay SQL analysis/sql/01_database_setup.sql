/*
STEP 1
DATE: May 27, 2026
NAME: David An

PURPOSE:
Create and select the project database.

This step initializes:
- The main project database
- The workspace where all tables, queries,
  and analysis will be stored

WHY THIS MATTERS:
Creating a dedicated database helps organize the
project environment and ensures all SQL operations
are performed in the correct workspace.

SCREENSHOT:
01_database_setup.png
*/

-- Create a new database for this project
CREATE DATABASE flight_analysis;
-- Select the database so all work happens inside it
USE flight_analysis
