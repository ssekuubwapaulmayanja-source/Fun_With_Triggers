/*
============================================================
  Script Header
============================================================
  Author:         Paul Ssekuubwa Mayanja
  Date Created:   2025
  Database:       EC_IT143_DA
  Script Name:    EC_IT143_6.3_fwt_s5_PSM.sql
  Assignment:     6.3 -- Fun with Triggers -- Step 5
  Description:    Step 5 -- Test the triggers.
============================================================
*/

USE EC_IT143_DA;
GO

-- BEFORE: both audit columns should be NULL
SELECT
    CustomerID,
    ContactName,
    last_modified_date,
    last_modified_by
FROM dbo.t_w3_schools_customers
WHERE CustomerID = 'ALFKI';
GO

-- Fire the triggers by updating the row
UPDATE dbo.t_w3_schools_customers
SET City = 'Berlin'
WHERE CustomerID = 'ALFKI';
GO

-- AFTER: both audit columns should now be populated
SELECT
    CustomerID,
    ContactName,
    City,
    last_modified_date,
    last_modified_by
FROM dbo.t_w3_schools_customers
WHERE CustomerID = 'ALFKI';
-- Expected: last_modified_date = today, last_modified_by = your login

-- Confirm a row NOT updated still shows NULL
SELECT
    CustomerID,
    ContactName,
    last_modified_date,
    last_modified_by
FROM dbo.t_w3_schools_customers
WHERE CustomerID = 'ANATR';
-- Expected: still NULL