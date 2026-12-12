IF EXISTS (SELECT 1 FROM sys.procedures WHERE NAME = 'CustomerOrderHistory' AND type='P')
DROP PROCEDURE CustomerOrderHistory
GO
IF EXISTS (SELECT 1 FROM sys.procedures WHERE NAME = 'WorkSchedule' AND
type='P')
DROP PROCEDURE WorkSchedule 
GO
IF EXISTS (SELECT 1 FROM sys.procedures WHERE NAME = 'DailySalesReport' AND
type='P')
DROP PROCEDURE DailySalesReport
GO
IF EXISTS (SELECT 1 FROM sys.procedures WHERE NAME = 'InventoryCheck' AND
type='P')
DROP PROCEDURE InventoryCheck
GO
IF EXISTS (SELECT 1 FROM sys.procedures WHERE NAME = 'UpdateCustomerInformation' AND
type='P')
DROP PROCEDURE UpdateCustomerInformation
GO


CREATE PROCEDURE CustomerOrderHistory
@firstname varchar(30),
@lastname varchar(30)
AS
SELECT TOP (100) PERCENT
dbo.Customer.FirstName,
dbo.Customer.LastName,
dbo.Orders.OrderID,
dbo.Orders.OrderDate,
dbo.Orders.TotalAmount
FROM dbo.Customer
INNER JOIN dbo.Orders ON dbo.Customer.CustomerID = dbo.Orders.CustomerID
WHERE (dbo.Customer.FirstName = @firstname) AND (dbo.Customer.LastName = @lastname)
ORDER BY OrderDate DESC
GO


CREATE PROCEDURE WorkSchedule
@firstname varchar(30),
@lastname varchar(30)
AS
SELECT TOP (100) PERCENT
dbo.Employee.FirstName,
dbo.Employee.LastName,
dbo.EmployeeWorkSchedule.WorkDate,
dbo.EmployeeWorkSchedule.StartShift1,
dbo.EmployeeWorkSchedule.EndShift1
FROM dbo.Employee
INNER JOIN dbo.EmployeeWorkSchedule ON
 dbo.Employee.EmployeeID = dbo.EmployeeWorkSchedule.EmployeeID
WHERE (dbo.Employee.FirstName = @firstname) AND (dbo.Employee.LastName = @lastname)
GO


CREATE PROCEDURE DailySalesReport
AS
SELECT TOP (100) PERCENT
cast(dbo.Orders.OrderDate as date) AS Dates,
count(dbo.Orders.OrderID) AS TotalOrders,
sum(dbo.Orders.TotalAmount) AS TotalSales
FROM dbo.Orders
GROUP BY cast(dbo.Orders.OrderDate as date)
ORDER BY Dates DESC
GO


CREATE PROCEDURE InventoryCheck
AS
SELECT TOP (100) PERCENT
dbo.Ingredients.IngredientName,
dbo.InventoryBatch.Quantity,
dbo.InventoryBatch.BatchID,
dbo.InventoryBatch.ExpirationDate
FROM dbo.Ingredients
INNER JOIN dbo.InventoryBatch ON dbo.Ingredients.IngredientID = dbo.InventoryBatch.IngredientID
WHERE dbo.InventoryBatch.Quantity < 200
GO


CREATE PROCEDURE UpdateCustomerInformation
@customerid uniqueidentifier,
@firstname varchar(30),
@lastname varchar(30),
@email varchar(50)
AS
UPDATE dbo.Customer
SET FirstName = @firstname,
    LastName = @lastname,
    EmailAddress = @email
WHERE CustomerID = @customerid
GO 
