/*
============================================================
  Script Header
============================================================
  Author:         Paul Ssekuubwa Mayanja
  Date Created:   2025
  Database:       EC_IT143_DA
  Script Name:    EC_IT143_6.3_fwt_s2_PSM.sql
  Assignment:     6.3 -- Fun with Triggers -- Step 2
  Description:    Step 2 -- Add audit columns to the table.
============================================================
*/

USE EC_IT143_DA;
GO

-- Add last_modified_date column
IF NOT EXISTS (
    SELECT 1 FROM sys.columns
    WHERE object_id = OBJECT_ID('dbo.t_w3_schools_customers')
      AND name = 'last_modified_date'
)
BEGIN
    ALTER TABLE dbo.t_w3_schools_customers
    ADD last_modified_date DATETIME NULL;
    PRINT 'Column last_modified_date added.';
END
ELSE
    PRINT 'Column last_modified_date already exists.';
GO

-- Add last_modified_by column
IF NOT EXISTS (
    SELECT 1 FROM sys.columns
    WHERE object_id = OBJECT_ID('dbo.t_w3_schools_customers')
      AND name = 'last_modified_by'
)
BEGIN
    ALTER TABLE dbo.t_w3_schools_customers
    ADD last_modified_by VARCHAR(100) NULL;
    PRINT 'Column last_modified_by added.';
END
ELSE
    PRINT 'Column last_modified_by already exists.';
GO

-- Confirm both columns exist and are NULL
SELECT
    CustomerID,
    ContactName,
    last_modified_date,
    last_modified_by
FROM dbo.t_w3_schools_customers
ORDER BY CustomerID;