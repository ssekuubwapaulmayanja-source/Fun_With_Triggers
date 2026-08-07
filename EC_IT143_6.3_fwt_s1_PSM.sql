/*
============================================================
  Script Header
============================================================
  Author:         Paul Ssekuubwa Mayanja
  Date Created:   2025
  Database:       EC_IT143_DA
  Script Name:    EC_IT143_6.3_fwt_s1_PSM.sql
  Assignment:     6.3 -- Fun with Triggers -- Step 1
  Description:    Step 1 -- Start with a question.
============================================================
*/

/*
  SIMPLE QUESTION:
  "How do I set a last_modified_date field automatically
   every time a row is updated?"

  WHY NOT A DEFAULT CONSTRAINT?
  A default only fires on INSERT, not on UPDATE.
  A trigger fires on UPDATE -- that is the right tool.
*/

USE EC_IT143_DA;
GO

SELECT TOP 5
    CustomerID,
    ContactName,
    City,
    Country
FROM dbo.t_w3_schools_customers
ORDER BY CustomerID;