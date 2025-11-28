WITH CTE AS (
    SELECT 
        ContactName,
        --dbo.fn_GetFirstName(ContactName) AS FnValue,
        LEFT(ContactName, CHARINDEX(' ', ContactName + ' ') - 1) AS Expected
    FROM dbo.t_w3_schools_customers
)

SELECT *
FROM CTE
--WHERE FnValue <> Expected;  -- This should return 0 rows if your function works
