/*
============================================================
  Script Header
============================================================
  Author:         Paul Ssekuubwa Mayanja
  Date Created:   2025
  Database:       EC_IT143_DA
  Script Name:    EC_IT143_6.3_fwt_s3_PSM.sql
  Assignment:     6.3 -- Fun with Triggers -- Step 3
  Description:    Step 3 -- Research and test a solution.
  Resources:
    https://learn.microsoft.com/en-us/sql/t-sql/statements/create-trigger-transact-sql
    https://learn.microsoft.com/en-us/sql/t-sql/functions/suser-name-transact-sql
    https://learn.microsoft.com/en-us/sql/t-sql/functions/getdate-transact-sql
============================================================
*/

USE EC_IT143_DA;
GO

-- Test the two key functions the trigger will use
SELECT
    GETDATE()     AS CurrentDateTime,
    SUSER_NAME()  AS CurrentServerUser;