--code used

--CREATE TABLE orders (
--OrderID INT IDENTITY(1,1) PRIMARY KEY,
--ProductID INT,
--City VARCHAR(50),
--Quantity INT,
--Revenue INT,
--DeliveryStatus VARCHAR(20),
--DeliveryTime INT,
--PaymentMethod VARCHAR(20),
--CustomerType VARCHAR(20),
--OrderTime DATETIME
--);

-- *****************************************

--CREATE PROCEDURE InsertRandomOrder
--AS
--BEGIN

--DECLARE @product INT
--DECLARE @city VARCHAR(50)
--DECLARE @quantity INT
--DECLARE @revenue INT
--DECLARE @status VARCHAR(20)
--DECLARE @deliveryTime INT
--DECLARE @payment VARCHAR(20)
--DECLARE @customer VARCHAR(20)

--SET @product = FLOOR(RAND()*4)+1
--SET @quantity = FLOOR(RAND()*3)+1
--SET @city = CHOOSE(FLOOR(RAND()*5)+1,'Delhi','Mumbai','Bangalore','Jaipur','Hyderabad')
--SET @status = CHOOSE(FLOOR(RAND()*3)+1,'Delivered','In Transit','Delayed')
--SET @deliveryTime = FLOOR(RAND()*60)+10
--SET @payment = CHOOSE(FLOOR(RAND()*4)+1,'UPI','Card','NetBanking','Cash')
--SET @customer = CHOOSE(FLOOR(RAND()*2)+1,'New','Returning')

--SET @revenue = @quantity * 20000

--INSERT INTO orders
--(ProductID,City,Quantity,Revenue,DeliveryStatus,DeliveryTime,PaymentMethod,CustomerType,OrderTime)
--VALUES
--(@product,@city,@quantity,@revenue,@status,@deliveryTime,@payment,@customer,GETDATE())

--END


--*****************

--gives null values so using another code--

--*****************


--CREATE PROCEDURE InsertRandomOrder
--AS
--BEGIN

--DECLARE @product INT
--DECLARE @cityIndex INT
--DECLARE @quantity INT
--DECLARE @statusIndex INT
--DECLARE @deliveryTime INT
--DECLARE @paymentIndex INT
--DECLARE @customerIndex INT
--DECLARE @revenue INT

--SET @product = FLOOR(RAND()*4)+1
--SET @cityIndex = FLOOR(RAND()*5)+1
--SET @quantity = FLOOR(RAND()*3)+1
--SET @statusIndex = FLOOR(RAND()*3)+1
--SET @deliveryTime = FLOOR(RAND()*60)+10
--SET @paymentIndex = FLOOR(RAND()*4)+1
--SET @customerIndex = FLOOR(RAND()*2)+1

--SET @revenue = @quantity * BasePrice

--INSERT INTO orders
--(ProductID,City,Quantity,Revenue,DeliveryStatus,DeliveryTime,PaymentMethod,CustomerType,OrderTime)
--VALUES
--(
--@product,
--CHOOSE(@cityIndex,'Delhi','Mumbai','Bangalore','Jaipur','Hyderabad'),
--@quantity,
--@revenue,
--CHOOSE(@statusIndex,'Delivered','In Transit','Delayed'),
--@deliveryTime,
--CHOOSE(@paymentIndex,'UPI','Card','NetBanking','Cash'),
--CHOOSE(@customerIndex,'New','Returning'),
--GETDATE()
--)

--END

--*****************

-- to generate orders -- 

--WHILE 1=1
--BEGIN
--EXEC InsertRandomOrder
--WAITFOR DELAY '00:00:03'
--END

--************************************************


--CREATE TABLE operations_metrics (
--MetricTime DATETIME,
--SystemLoad INT,
--DriverAvailability INT,
--WarehouseLoad INT
--);

--*****************

--CREATE PROCEDURE InsertMetrics
--AS
--BEGIN

--DECLARE @delayedOrders INT
--DECLARE @driverAvailability INT
--DECLARE @warehouseLoad INT
--DECLARE @systemLoad INT

---- count delayed orders
--SELECT @delayedOrders = COUNT(*)
--FROM orders
--WHERE DeliveryStatus = 'Delayed'

---- reduce drivers when delays increase
--SET @driverAvailability = 40 - @delayedOrders

--IF @driverAvailability < 5
--SET @driverAvailability = 5

---- random loads
--SET @warehouseLoad = FLOOR(RAND()*100)
--SET @systemLoad = FLOOR(RAND()*100)

--INSERT INTO operations_metrics
--VALUES(
--GETDATE(),
--@systemLoad,
--@driverAvailability,
--@warehouseLoad
--)

--END

--********************************************

-- to get both orders and operation_metrices

--WHILE 1=1
--BEGIN

--EXEC InsertRandomOrder
--EXEC InsertMetrics

--WAITFOR DELAY '00:00:03'

--END

--SELECT COUNT(*) FROM orders

--***********************************************

-- product table

--CREATE TABLE products (
--ProductID INT PRIMARY KEY,
--ProductName VARCHAR(50),
--Category VARCHAR(50),
--BasePrice INT
--);

--***************

--INSERT INTO products VALUES (1,'Laptop','Electronics',70000);
--INSERT INTO products VALUES (2,'Phone','Electronics',20000);
--INSERT INTO products VALUES (3,'Tablet','Electronics',30000);
--INSERT INTO products VALUES (4,'Headphones','Accessories',3000);

--************************************************

-- adding FK

--ALTER TABLE orders
--ADD CONSTRAINT FK_Product
--FOREIGN KEY (ProductID)
--REFERENCES products(ProductID);

--*************************************************

-- ! base price not matching with revenue !

--*****************

--new procedure

--CREATE PROCEDURE InsertRandomOrder
--AS
--BEGIN

--DECLARE @product INT
--DECLARE @cityIndex INT
--DECLARE @quantity INT
--DECLARE @statusIndex INT
--DECLARE @deliveryTime INT
--DECLARE @paymentIndex INT
--DECLARE @customerIndex INT
--DECLARE @revenue INT
--DECLARE @basePrice INT

--SET @product = FLOOR(RAND()*4)+1
--SET @cityIndex = FLOOR(RAND()*5)+1
--SET @quantity = FLOOR(RAND()*3)+1
--SET @statusIndex = FLOOR(RAND()*3)+1
--SET @deliveryTime = FLOOR(RAND()*60)+10
--SET @paymentIndex = FLOOR(RAND()*4)+1
--SET @customerIndex = FLOOR(RAND()*2)+1

---- get base price from products table
--SELECT @basePrice = BasePrice
--FROM products
--WHERE ProductID = @product

--SET @revenue = @quantity * @basePrice

--INSERT INTO orders
--(ProductID,City,Quantity,Revenue,DeliveryStatus,DeliveryTime,PaymentMethod,CustomerType,OrderTime)
--VALUES
--(
--@product,
--CHOOSE(@cityIndex,'Delhi','Mumbai','Bangalore','Jaipur','Hyderabad'),
--@quantity,
--@revenue,
--CHOOSE(@statusIndex,'Delivered','In Transit','Delayed'),
--@deliveryTime,
--CHOOSE(@paymentIndex,'UPI','Card','NetBanking','Cash'),
--CHOOSE(@customerIndex,'New','Returning'),
--GETDATE()
--)

--END

--**********************************************************

-- evrything done here !

--**********************************************************

--problem occouring in line chart for orders by time. so changing datetime format from sec to min

--ALTER TABLE orders
--ADD OrderMinute AS FORMAT(OrderTime,'HH:mm');

--*********************************************************

EXEC InsertRandomOrder;
EXEC InsertMetrics;
--run this to generate data 1 time / to run the stored procedure

drop procedure InsertRandomOrder;
drop procedure InsertMetrics;
-- to drop the procedure if needed

select * from orders;
select * from operations_metrics;
select * from products;
--to preview updated tables


WHILE 1=1
BEGIN

EXEC InsertRandomOrder;
EXEC InsertMetrics;

WAITFOR DELAY '00:00:03'  --generate data in every 3 sec

END 
-- use this to generate data in specific intervals




--SELECT 
--DATEPART(MINUTE, OrderTime) AS Minute,
--COUNT(*) AS Orders
--FROM orders
--GROUP BY DATEPART(MINUTE, OrderTime)

-- this was used to fix ordertime column to solve issue in line chart for orders per minute

