/*
============================================================
  Script Header
============================================================
  Author:         Paul Ssekuubwa Mayanja
  Date Created:   2025
  Database:       EC_IT143_DA
  Script Name:    EC_IT143_6.3_fwt_s6_PSM.sql
  Assignment:     6.3 -- Fun with Triggers -- Step 6
  Description:    Step 6 -- Ask the next question.
                  Demonstrate full audit trail.
============================================================
*/

USE EC_IT143_DA;
GO

-- Update all Germany customers to demonstrate bulk audit trail
UPDATE dbo.t_w3_schools_customers
SET ContactName = ContactName
WHERE Country = 'Germany';
GO

-- View audit trail for Germany customers
SELECT
    CustomerID,
    ContactName,
    Country,
    last_modified_date,
    last_modified_by
FROM dbo.t_w3_schools_customers
WHERE Country = 'Germany'
ORDER BY last_modified_date DESC;

-- Summary: modified vs not yet modified
SELECT
    CASE
        WHEN last_modified_date IS NULL
        THEN 'Not yet modified'
        ELSE 'Has been modified'
    END          AS ModificationStatus,
    COUNT(*)     AS RecordCount
FROM dbo.t_w3_schools_customers
GROUP BY
    CASE
        WHEN last_modified_date IS NULL
        THEN 'Not yet modified'
        ELSE 'Has been modified'
    END;