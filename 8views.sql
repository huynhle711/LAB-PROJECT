IF EXISTS (SELECT 1 FROM sysobjects WHERE id=object_id('CustomerOrderEmployee') AND
type='V')
DROP VIEW CustomerOrderEmployee
GO

IF EXISTS (SELECT 1 FROM sysobjects WHERE id=object_id('HighRewardPointCustomers') AND
type='V')
DROP VIEW HighRewardPointCustomers
GO

IF EXISTS (SELECT 1 FROM sysobjects WHERE id=object_id('EmployeeSchedule')
AND type='V')
DROP VIEW EmployeeSchedule
GO

IF EXISTS (SELECT 1 FROM sysobjects WHERE id=object_id('AboveAverageOrders') AND
type='V')
DROP VIEW AboveAverageOrders
GO

IF EXISTS (SELECT 1 FROM sysobjects WHERE id=object_id('CashierWorkSchedule') AND
type='V')
DROP VIEW CashierWorkSchedule
GO

IF EXISTS (SELECT 1 FROM sysobjects WHERE id=object_id('SupplierInventoryBatch') AND
type='V')
DROP VIEW SupplierInventoryBatch
GO
IF EXISTS (SELECT 1 FROM sysobjects WHERE id=object_id('CashierList') AND
type='V')
DROP VIEW CashierList
GO

IF EXISTS (SELECT 1 FROM sysobjects WHERE id=object_id('AllEmployees') AND
type='V')
DROP VIEW AllEmployees
GO

CREATE VIEW CustomerOrderEmployee
AS
SELECT TOP (100) PERCENT
dbo.Customer.FirstName, 
dbo.Customer.LastName,
dbo.Orders.OrderID,
dbo.Employee.FirstName as Employee_FirstName
FROM dbo.Customer, dbo.Employee, dbo.Orders, dbo.RewardAccount
WHERE dbo.Customer.CustomerID = dbo.Orders.CustomerID
AND dbo.Orders.EmployeeID = dbo.Employee.EmployeeID
AND dbo.Customer.CustomerID = dbo.RewardAccount.CustomerID
GO

CREATE VIEW HighRewardPointCustomers
AS 
SELECT TOP (100) PERCENT
dbo.Orders.OrderID,
dbo.Orders.OrderDate,
dbo.Customer.FirstName as Customer_FirstName,
dbo.RewardAccount.MemberSince
FROM dbo.Customer
INNER JOIN dbo.Orders ON dbo.Customer.CustomerID = dbo.Orders.CustomerID
INNER JOIN dbo.RewardAccount ON dbo.Customer.CustomerID = dbo.RewardAccount.CustomerID
WHERE dbo.RewardAccount.CurrentPoints > 100  
GO 

CREATE VIEW EmployeeSchedule
AS 
SELECT TOP (100) PERCENT
dbo.Employee.FirstName,
dbo.Employee.LastName,
dbo.Employee.Position,
dbo.EmployeeWorkSchedule.WorkDate
FROM dbo.Employee
INNER JOIN dbo.EmployeeWorkSchedule ON dbo.Employee.EmployeeID = dbo.EmployeeWorkSchedule.EmployeeID
INNER JOIN dbo.ShiftManagement ON dbo.Employee.EmployeeID = dbo.ShiftManagement.EmployeeID
Order BY dbo.Employee.LastName ASC, dbo.Employee.FirstName ASC
GO

CREATE VIEW AboveAverageOrders
AS
SELECT TOP (100) PERCENT
    dbo.Orders.OrderID,
    dbo.Orders.OrderDate,
    dbo.Customer.FirstName,
    dbo.MenuItems.ItemName,
    dbo.OrderDetail.Quantity,
    dbo.Orders.TotalAmount
FROM dbo.Orders
INNER JOIN dbo.Customer
    ON dbo.Orders.CustomerID = dbo.Customer.CustomerID
INNER JOIN dbo.OrderDetail
    ON dbo.Orders.OrderID = dbo.OrderDetail.OrderID
INNER JOIN dbo.MenuItems
    ON dbo.OrderDetail.ItemID = dbo.MenuItems.ItemID
WHERE dbo.Orders.TotalAmount >
(
    SELECT AVG(dbo.Orders.TotalAmount)
    FROM dbo.Orders
)
GO

CREATE VIEW CashierWorkSchedule
AS
SELECT TOP (100) PERCENT
    dbo.Employee.FirstName,
    dbo.Employee.LastName,
    dbo.EmployeeWorkSchedule.WorkDate,
    dbo.Employee.Position
FROM dbo.Employee
INNER JOIN dbo.EmployeeWorkSchedule ON dbo.Employee.EmployeeID = dbo.EmployeeWorkSchedule.EmployeeID
WHERE dbo.Employee.Position = 'Cashier'

GO

CREATE VIEW SupplierInventoryBatch
AS
SELECT TOP (100) PERCENT
    dbo.Supplier.SupplierID,
    dbo.Supplier.SupplierName,
    dbo.InventoryBatch.BatchID,
    dbo.InventoryBatch.Quantity
FROM dbo.Supplier
LEFT OUTER JOIN dbo.InventoryBatch
    ON dbo.Supplier.SupplierID = dbo.InventoryBatch.SupplierID
GO

CREATE VIEW CashierList
AS 
SELECT TOP (100) PERCENT
    dbo.Employee.FirstName,
    dbo.Employee.LastName
From dbo.Employee
WHERE dbo.Employee.Position = 'Cashier'
GO

CREATE VIEW AllEmployees
AS
SELECT TOP (100) PERCENT *
FROM dbo.Employee
go
