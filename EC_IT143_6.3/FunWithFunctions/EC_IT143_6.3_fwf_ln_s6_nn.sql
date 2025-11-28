SELECT ContactName,
       --dbo.fn_GetLastName(ContactName) AS UDF_LastName,
       RIGHT(ContactName, LEN(ContactName) - CHARINDEX(' ', ContactName)) AS Query_LastName
FROM dbo.t_w3_schools_customers;
