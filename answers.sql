-- Use the salesDB database

USE salesDB;

-------------------------------------------------
-- Question 1: Achieving First Normal Form (1NF)
-------------------------------------------------

-- Drop table if it already exists (for re-runs)
DROP TABLE IF EXISTS ProductDetail_1NF;

-- Create table in 1NF
CREATE TABLE ProductDetail_1NF (
    OrderID INT,
    CustomerName VARCHAR(100),
    Product VARCHAR(50)
);

-- Insert transformed rows (atomic product values)
INSERT INTO ProductDetail_1NF (OrderID, CustomerName, Product) VALUES
(101, 'John Doe', 'Laptop'),
(101, 'John Doe', 'Mouse'),
(102, 'Jane Smith', 'Tablet'),
(102, 'Jane Smith', 'Keyboard'),
(102, 'Jane Smith', 'Mouse'),
(103, 'Emily Clark', 'Phone');

-- Check 1NF data
SELECT * FROM ProductDetail_1NF;

-------------------------------------------------
-- Question 2: Achieving Second Normal Form (2NF)
-------------------------------------------------

-- Drop tables if they already exist
DROP TABLE IF EXISTS OrderDetails_2NF;
DROP TABLE IF EXISTS Orders;

-- Orders table (fixes partial dependency)
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(100)
);

-- Order details table
CREATE TABLE OrderDetails_2NF (
    OrderID INT,
    Product VARCHAR(50),
    Quantity INT,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

-- Insert into Orders table
INSERT INTO Orders (OrderID, CustomerName) VALUES
(101, 'John Doe'),
(102, 'Jane Smith'),
(103, 'Emily Clark');

-- Insert into OrderDetails_2NF table
INSERT INTO OrderDetails_2NF (OrderID, Product, Quantity) VALUES
(101, 'Laptop', 2),
(101, 'Mouse', 1),
(102, 'Tablet', 3),
(102, 'Keyboard', 1),
(102, 'Mouse', 2),
(103, 'Phone', 1);

-- Check 2NF data
SELECT * FROM Orders;
SELECT * FROM OrderDetails_2NF;
