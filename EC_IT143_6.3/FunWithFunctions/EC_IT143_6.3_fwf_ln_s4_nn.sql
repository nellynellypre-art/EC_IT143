-- Research sources:
-- https://www.sqlservertutorial.net/sql-server-string-functions/sql-server-charindex-function/
-- https://stackoverflow.com/questions/3435518

SELECT ContactName,
       RIGHT(ContactName, LEN(ContactName) - CHARINDEX(' ', ContactName)) AS LastName
FROM dbo.t_w3_schools_customers;
