-- Research links:
-- https://stackoverflow.com/questions/4204970
-- https://www.sqlservertutorial.net/sql-server-string-functions/sql-server-charindex-function/

SELECT ContactName,
       LEFT(ContactName, CHARINDEX(' ', ContactName + ' ') - 1) AS FirstName
FROM dbo.t_w3_schools_customers;
