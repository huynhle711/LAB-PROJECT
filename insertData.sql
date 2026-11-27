/* =====================================================
   CUSTOMER (20)
===================================================== */
DECLARE @Customers TABLE
(
    CustomerID UNIQUEIDENTIFIER,
    FirstName VARCHAR(50),
    LastName VARCHAR(50)
);
INSERT INTO Customer
(
    CustomerID,
    FirstName,
    LastName,
    PhoneNumber,
    EmailAddress
)
VALUES
(NEWID(),'John','Smith','2155551001','john.smith@email.com'),
(NEWID(),'Emma','Johnson','2155551002','emma.johnson@email.com'),
(NEWID(),'Michael','Brown','2155551003','michael.brown@email.com'),
(NEWID(),'Sophia','Davis','2155551004','sophia.davis@email.com'),
(NEWID(),'William','Miller','2155551005','william.miller@email.com'),
(NEWID(),'Olivia','Wilson','2155551006','olivia.wilson@email.com'),
(NEWID(),'James','Moore','2155551007','james.moore@email.com'),
(NEWID(),'Ava','Taylor','2155551008','ava.taylor@email.com'),
(NEWID(),'Benjamin','Anderson','2155551009','benjamin.anderson@email.com'),
(NEWID(),'Isabella','Thomas','2155551010','isabella.thomas@email.com'),
(NEWID(),'Lucas','Jackson','2155551011','lucas.jackson@email.com'),
(NEWID(),'Mia','White','2155551012','mia.white@email.com'),
(NEWID(),'Henry','Harris','2155551013','henry.harris@email.com'),
(NEWID(),'Charlotte','Martin','2155551014','charlotte.martin@email.com'),
(NEWID(),'Alexander','Garcia','2155551015','alexander.garcia@email.com'),
(NEWID(),'Amelia','Martinez','2155551016','amelia.martinez@email.com'),
(NEWID(),'Daniel','Robinson','2155551017','daniel.robinson@email.com'),
(NEWID(),'Harper','Clark','2155551018','harper.clark@email.com'),
(NEWID(),'Matthew','Rodriguez','2155551019','matthew.rodriguez@email.com'),
(NEWID(),'Evelyn','Lewis','2155551020','evelyn.lewis@email.com');

/* =====================================================
   EMPLOYEE (20)
===================================================== */

DECLARE @Employees TABLE(EmployeeID UNIQUEIDENTIFIER);

INSERT INTO Employee
OUTPUT INSERTED.EmployeeID INTO @Employees
VALUES
(NEWID(),'Sarah','Walker','2675552001','Manager','2021-03-15'),
(NEWID(),'David','Hall','2675552002','Barista','2022-01-10'),
(NEWID(),'Emily','Allen','2675552003','Barista','2022-02-15'),
(NEWID(),'Ryan','Young','2675552004','Cashier','2023-01-05'),
(NEWID(),'Grace','King','2675552005','Supervisor','2021-11-20'),
(NEWID(),'Nathan','Wright','2675552006','Barista','2023-04-01'),
(NEWID(),'Chloe','Scott','2675552007','Cashier','2022-08-10'),
(NEWID(),'Andrew','Green','2675552008','Barista','2023-03-14'),
(NEWID(),'Lily','Baker','2675552009','Barista','2023-05-20'),
(NEWID(),'Jack','Adams','2675552010','Cashier','2023-06-01'),
(NEWID(),'Ella','Nelson','2675552011','Barista','2023-07-01'),
(NEWID(),'Samuel','Carter','2675552012','Supervisor','2021-06-30'),
(NEWID(),'Zoe','Mitchell','2675552013','Cashier','2022-10-05'),
(NEWID(),'Logan','Perez','2675552014','Barista','2022-12-15'),
(NEWID(),'Hannah','Roberts','2675552015','Manager','2020-09-01'),
(NEWID(),'Levi','Turner','2675552016','Barista','2023-01-11'),
(NEWID(),'Aria','Phillips','2675552017','Cashier','2023-02-08'),
(NEWID(),'Mason','Campbell','2675552018','Barista','2021-07-22'),
(NEWID(),'Nora','Parker','2675552019','Supervisor','2020-12-01'),
(NEWID(),'Ethan','Evans','2675552020','Barista','2023-08-15');

/* =====================================================
   SUPPLIER (10)
===================================================== */

DECLARE @Suppliers TABLE(SupplierID UNIQUEIDENTIFIER);

INSERT INTO Supplier
OUTPUT INSERTED.SupplierID INTO @Suppliers
VALUES
(NEWID(),'Coffee Bean Imports','8005553001','sales@coffeebean.com','123 Market St','Philadelphia','PA','19103'),
(NEWID(),'Fresh Dairy Supply','8005553002','sales@freshdairy.com','500 Broad St','Philadelphia','PA','19107'),
(NEWID(),'Sweet Syrups Co','8005553003','sales@sweetsyrups.com','120 Walnut St','Philadelphia','PA','19106'),
(NEWID(),'Bakery Wholesale','8005553004','orders@bakery.com','501 Pine St','Philadelphia','PA','19147'),
(NEWID(),'Tea Traders','8005553005','sales@teatraders.com','44 Main Ave','Lancaster','PA','17601'),
(NEWID(),'Organic Farms','8005553006','sales@organic.com','200 Green Rd','Reading','PA','19601'),
(NEWID(),'Chocolate Source','8005553007','sales@choco.com','88 Cocoa Dr','Hershey','PA','17033'),
(NEWID(),'Fresh Fruit Dist.','8005553008','sales@fruit.com','60 Orchard Rd','Allentown','PA','18101'),
(NEWID(),'Ice Products','8005553009','sales@iceprod.com','10 Frozen Ave','Bethlehem','PA','18015'),
(NEWID(),'Packaging Plus','8005553010','sales@packaging.com','90 Box Ln','Philadelphia','PA','19120');

/* =====================================================
   INGREDIENTS (20)
===================================================== */

DECLARE @Ingredients TABLE(IngredientID UNIQUEIDENTIFIER);

INSERT INTO Ingredients
OUTPUT INSERTED.IngredientID INTO @Ingredients
VALUES
(NEWID(),'Espresso Beans'),
(NEWID(),'Whole Milk'),
(NEWID(),'Oat Milk'),
(NEWID(),'Almond Milk'),
(NEWID(),'Vanilla Syrup'),
(NEWID(),'Caramel Syrup'),
(NEWID(),'Mocha Syrup'),
(NEWID(),'Whipped Cream'),
(NEWID(),'Chocolate Powder'),
(NEWID(),'Green Tea Powder'),
(NEWID(),'Black Tea'),
(NEWID(),'Lemon Juice'),
(NEWID(),'Strawberry Puree'),
(NEWID(),'Blueberry Puree'),
(NEWID(),'Sugar'),
(NEWID(),'Ice'),
(NEWID(),'Croissant Dough'),
(NEWID(),'Muffin Mix'),
(NEWID(),'Bagel Dough'),
(NEWID(),'Cream Cheese');

/* =====================================================
   MENU ITEM TYPES (6)
===================================================== */

DECLARE @Types TABLE(MenuItemTypeID UNIQUEIDENTIFIER);

INSERT INTO MenuItemTypes
OUTPUT INSERTED.MenuItemTypeID INTO @Types
VALUES
(NEWID(),'Coffee'),
(NEWID(),'Tea'),
(NEWID(),'Cold Beverage'),
(NEWID(),'Pastry'),
(NEWID(),'Sandwich'),
(NEWID(),'Seasonal');

/* =====================================================
   REWARD ACCOUNTS (20)
===================================================== */

INSERT INTO RewardAccount
(
    RewardID,
    CustomerID,
    CurrentPoints,
    MemberSince
)
SELECT
    NEWID(),
    c.CustomerID,
    0,
    CAST(GETDATE() AS DATE)
FROM Customer c
WHERE NOT EXISTS
(
    SELECT 1
    FROM RewardAccount r
    WHERE r.CustomerID = c.CustomerID
);


/* =====================================================
   MENU ITEMS (20)
===================================================== */

DECLARE @Coffee UNIQUEIDENTIFIER=(SELECT TOP 1 MenuItemTypeID FROM MenuItemTypes WHERE TypeName='Coffee');
DECLARE @Tea UNIQUEIDENTIFIER=(SELECT TOP 1 MenuItemTypeID FROM MenuItemTypes WHERE TypeName='Tea');
DECLARE @Cold UNIQUEIDENTIFIER=(SELECT TOP 1 MenuItemTypeID FROM MenuItemTypes WHERE TypeName='Cold Beverage');
DECLARE @Pastry UNIQUEIDENTIFIER=(SELECT TOP 1 MenuItemTypeID FROM MenuItemTypes WHERE TypeName='Pastry');
DECLARE @Sandwich UNIQUEIDENTIFIER=(SELECT TOP 1 MenuItemTypeID FROM MenuItemTypes WHERE TypeName='Sandwich');
DECLARE @Seasonal UNIQUEIDENTIFIER=(SELECT TOP 1 MenuItemTypeID FROM MenuItemTypes WHERE TypeName='Seasonal');

INSERT INTO MenuItems VALUES
(NEWID(),@Coffee,'Espresso',2.99),
(NEWID(),@Coffee,'Americano',3.49),
(NEWID(),@Coffee,'Latte',4.99),
(NEWID(),@Coffee,'Cappuccino',4.79),
(NEWID(),@Coffee,'Mocha',5.49),
(NEWID(),@Tea,'Chai Tea',4.25),
(NEWID(),@Tea,'Green Tea',3.95),
(NEWID(),@Cold,'Iced Coffee',4.50),
(NEWID(),@Cold,'Cold Brew',5.25),
(NEWID(),@Pastry,'Butter Croissant',3.25),
(NEWID(),@Pastry,'Blueberry Muffin',3.50),
(NEWID(),@Pastry,'Chocolate Muffin',3.50),
(NEWID(),@Sandwich,'Turkey Sandwich',7.99),
(NEWID(),@Sandwich,'Ham Sandwich',7.49),
(NEWID(),@Sandwich,'Veggie Wrap',6.99),
(NEWID(),@Seasonal,'Pumpkin Spice Latte',5.99),
(NEWID(),@Seasonal,'Peppermint Mocha',5.99),
(NEWID(),@Cold,'Strawberry Refresher',4.99),
(NEWID(),@Cold,'Blueberry Smoothie',5.49),
(NEWID(),@Pastry,'Everything Bagel',2.99);

/* =====================================================
   INVENTORY BATCH (20)
===================================================== */

INSERT INTO InventoryBatch
SELECT TOP 20
    NEWID(),
    i.IngredientID,
    s.SupplierID,
    50 + ABS(CHECKSUM(NEWID())) % 500,
    DATEADD(DAY,-30,GETDATE()),
    DATEADD(DAY,90,GETDATE()),
    CAST((1 + RAND(CHECKSUM(NEWID())) * 15) AS DECIMAL(10,2))
FROM Ingredients i
CROSS JOIN Supplier s;

/* =====================================================
   EMPLOYEE WORK SCHEDULE (20)
===================================================== */

INSERT INTO EmployeeWorkSchedule
SELECT TOP 20
    NEWID(),
    EmployeeID,
    DATEADD(DAY,ROW_NUMBER() OVER(ORDER BY EmployeeID),GETDATE()),
    '08:00',
    '16:00',
    NULL,
    NULL
FROM Employee;

/* =====================================================
   SHIFT MANAGEMENT (20)
===================================================== */
INSERT INTO ShiftManagement
(
    ShiftID,
    EmployeeID,
    ShiftDate,
    ClockIn,
    ClockOut
)
SELECT
    NEWID(),
    EmployeeID,
    ShiftDate,
    DATEADD(HOUR,8,CAST(ShiftDate AS DATETIME)),
    DATEADD(HOUR,16,CAST(ShiftDate AS DATETIME))
FROM
(
    SELECT TOP 20
        EmployeeID,
        DATEADD(DAY,
                ROW_NUMBER() OVER(ORDER BY EmployeeID) - 1,
                CAST('2024-04-01' AS DATE)) AS ShiftDate
    FROM Employee
) S;
/* =====================================================
   ORDERS (20)
===================================================== */

INSERT INTO Orders
SELECT TOP 20
    NEWID(),
    c.CustomerID,
    e.EmployeeID,
    DATEADD(DAY,-ABS(CHECKSUM(NEWID()))%60,GETDATE()),
    CAST(5 + ABS(CHECKSUM(NEWID()))%25 AS DECIMAL(10,2))
FROM Customer c
CROSS JOIN Employee e;

/* =====================================================
   ORDER DETAIL (20)
===================================================== */

INSERT INTO OrderDetail
SELECT TOP 20
    NEWID(),
    o.OrderID,
    m.ItemID,
    1 + ABS(CHECKSUM(NEWID()))%3
FROM Orders o
CROSS JOIN MenuItems m;

/* =====================================================
   REWARD POINTS (20)
===================================================== */
INSERT INTO Join_RewardEarnPoints
(
    OrderID,
    RewardID,
    PointEarned,
    TransactionDate
)
SELECT
    o.OrderID,
    MIN(r.RewardID),
    CAST(o.TotalAmount * 10 AS INT),
    o.OrderDate
FROM Orders o
INNER JOIN RewardAccount r
    ON r.CustomerID = o.CustomerID
WHERE NOT EXISTS
(
    SELECT 1
    FROM Join_RewardEarnPoints j
    WHERE j.OrderID = o.OrderID
)
GROUP BY
    o.OrderID,
    o.TotalAmount,
    o.OrderDate;

/* =====================================================
   ITEM INGREDIENT USAGE (20)
===================================================== */

INSERT INTO Join_ItemIngredientUsage
(
    ItemID,
    IngredientID,
    QuantityInML,
    QuantityInGram
)
SELECT
    m.ItemID,
    i.IngredientID,
    250,
    NULL
FROM MenuItems m
INNER JOIN Ingredients i
    ON i.IngredientName = 'Whole Milk'
WHERE m.ItemName IN ('Latte','Cappuccino','Mocha')
AND NOT EXISTS
(
    SELECT 1
    FROM Join_ItemIngredientUsage j
    WHERE j.ItemID = m.ItemID
      AND j.IngredientID = i.IngredientID
);
