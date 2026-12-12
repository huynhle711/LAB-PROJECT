EXEC dbo.CustomerOrderHistory
    @firstname = 'Olivia',
    @lastname = 'Wilson'
GO

EXEC DailySalesReport
GO

EXEC InventoryCheck
GO

EXEC dbo.UpdateCustomerInformation
    @customerid = 'A1000001-0000-4000-8000-000000000003',
    @firstname = 'Daniel',
    @lastname = 'Kim',
    @email = 'daniel11@example.com'
GO

EXEC WorkSchedule
@firstname = 'Ella' ,
@lastname = 'Nelson' 
GO

