/*
============================================================
  Script Header
============================================================
  Author:         Paul Ssekuubwa Mayanja
  Date Created:   2025
  Database:       EC_IT143_DA
  Script Name:    EC_IT143_6.3_fwt_s4_PSM.sql
  Assignment:     6.3 -- Fun with Triggers -- Step 4
  Description:    Step 4 -- Create both after-update triggers.
                  Trigger 1: tr_customers_last_modified_date
                  Trigger 2: tr_customers_last_modified_by
============================================================
*/

USE EC_IT143_DA;
GO

-- TRIGGER 1: stamp last_modified_date on every UPDATE
IF OBJECT_ID('dbo.tr_customers_last_modified_date', 'TR') IS NOT NULL
    DROP TRIGGER dbo.tr_customers_last_modified_date;
GO

CREATE TRIGGER dbo.tr_customers_last_modified_date
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE c
    SET c.last_modified_date = GETDATE()
    FROM dbo.t_w3_schools_customers c
        INNER JOIN inserted i
            ON c.CustomerID = i.CustomerID;
END;
GO

PRINT 'Trigger tr_customers_last_modified_date created.';
GO

-- TRIGGER 2: stamp last_modified_by on every UPDATE
IF OBJECT_ID('dbo.tr_customers_last_modified_by', 'TR') IS NOT NULL
    DROP TRIGGER dbo.tr_customers_last_modified_by;
GO

CREATE TRIGGER dbo.tr_customers_last_modified_by
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE c
    SET c.last_modified_by = SUSER_NAME()
    FROM dbo.t_w3_schools_customers c
        INNER JOIN inserted i
            ON c.CustomerID = i.CustomerID;
END;
GO

PRINT 'Trigger tr_customers_last_modified_by created.';
GO