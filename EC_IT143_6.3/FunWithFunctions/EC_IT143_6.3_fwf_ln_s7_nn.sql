SELECT ContactName
FROM dbo.t_w3_schools_customers
--WHERE dbo.fn_GetLastName(ContactName)
      --<> RIGHT(ContactName, LEN(ContactName) - CHARINDEX(' ', ContactName));
