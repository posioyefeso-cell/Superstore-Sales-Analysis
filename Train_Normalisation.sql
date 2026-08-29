-- Insert values into the new orders table from the train table
USE Superstore
INSERT INTO Orders (Order_ID,Order_Date,Ship_Date,Ship_Mode)
SELECT DISTINCT Order_ID, Order_Date,Ship_Date,Ship_Mode
FROM train
SELECT * FROM Orders

INSERT INTO Customers(Customer_ID,Customer_Name, Segment, Country, City, State, Postal_Code, Region)
SELECT DISTINCT Customer_ID, Customer_Name, Segment, Country, City, State,Postal_Code,Region
FROM train


-- Add customer id to orders
UPDATE o
Set o.Customer_ID = t.Customer_ID
FROM Orders AS o
INNER JOIN train AS t
ON o.Order_ID = t.Order_ID
SELECT * FROM Superstore.dbo.Orders



-- Remove columns from customers table
ALTER TABLE Superstore.dbo.Customers
DROP COLUMN Country,State,City,Postal_Code,Region

--Add deleted columns to orders 
USE Superstore
ALTER TABLE Orders
ADD Country nvarchar(50),
City nvarchar(50),
State nvarchar(50),
Postal_Code nvarchar(15),
Region nvarchar(50)


-- Update orders table by adding values 
USE Superstore
UPDATE o
SET 
o.Country = t.Country,
o.City = t.City,
o.State = t.State,
o.Postal_Code = t.Postal_Code,
o.Region = t.Region
FROM Orders AS o
INNER JOIN train AS t
ON o.Order_ID = t.Order_ID
SELECT * FROM Orders


-- Set CustomerID as primary key
Use Superstore
ALTER TABLE Customers 
ADD CONSTRAINT PK_Customers PRIMARY KEY (Customer_ID)

-- Create foreign key constraints
USE Superstore
ALTER TABLE Orders
ADD CONSTRAINT FK_Orders_Customers
FOREIGN KEY (Customer_ID) REFERENCES Customers(Customer_ID)
SELECT * FROM Superstore.dbo.Customers


GO

-- insert specific values in the new products table from the train table
USE Superstore
INSERT INTO Products(Product_ID,Product_Name,Category,Sub_Category)
SELECT DISTINCT Product_ID,Product_Name,Category,Sub_Category
FROM train
SELECT * FROM Products
GO

-- Insert specific values in the new sales table from the train table
USE Superstore
INSERT INTO Sales(Order_ID,Product_ID,Sales_Amount)
SELECT DISTINCT Order_ID,Product_ID,Sales
FROM train

-- Add Order_ID as a foreign key constraint in the sales table
ALTER TABLE Superstore.dbo.Sales
ADD CONSTRAINT FK_Sales_Orders
FOREIGN KEY(Order_ID) REFERENCES Superstore.dbo.Orders(Order_ID)

-- Add Product_ID as a foreign key constraint in the sales table
ALTER TABLE Superstore.dbo.Sales
ADD CONSTRAINT FK_Sales_Products
FOREIGN KEY(Product_ID) REFERENCES Superstore.dbo.Products(Product_ID)

USE Superstore
SELECT * FROM Orders

SELECT * FROM Customers

USE Superstore
SELECT * FROM Products

SELECT *FROM Sales