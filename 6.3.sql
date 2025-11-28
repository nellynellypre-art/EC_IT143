-- Query 1 before index
SELECT *
FROM Sales.SalesOrderDetail
WHERE CarrierTrackingNumber = '4911-403C-98';

-- Create index 1
CREATE NONCLUSTERED INDEX IX_SalesOrderDetail_CarrierTrackingNumber
ON Sales.SalesOrderDetail (CarrierTrackingNumber);

-- Query 1 after index
SELECT *
FROM Sales.SalesOrderDetail
WHERE CarrierTrackingNumber = '4911-403C-98';


-- Query 2 before index
SELECT *
FROM Person.Person
WHERE MiddleName = 'E';

-- Create index 2
CREATE NONCLUSTERED INDEX IX_Person_MiddleName
ON Person.Person (MiddleName);

-- Query 2 after index
SELECT *
FROM Person.Person
WHERE MiddleName = 'E';
