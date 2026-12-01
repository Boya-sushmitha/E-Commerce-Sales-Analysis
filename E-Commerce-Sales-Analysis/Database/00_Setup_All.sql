-- setup_all.sql: creates ecommerce_db, tables and data in one go
-- 01_Create_Database.sql
DROP DATABASE IF EXISTS ecommerce_db;
CREATE DATABASE ecommerce_db;
USE ecommerce_db;
SHOW DATABASES;
-- 02_Create_Tables.sql
USE ecommerce_db;

CREATE TABLE Customers (
    customer_id   INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    email         VARCHAR(100),
    city          VARCHAR(50),
    join_date     DATE
);

CREATE TABLE Products (
    product_id   INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    category     VARCHAR(50),
    price        DECIMAL(10,2),
    stock        INT
);

CREATE TABLE Orders (
    order_id     INT PRIMARY KEY AUTO_INCREMENT,
    customer_id  INT,
    order_date   DATE,
    order_status VARCHAR(30),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Order_Items (
    item_id    INT PRIMARY KEY AUTO_INCREMENT,
    order_id   INT,
    product_id INT,
    quantity   INT,
    FOREIGN KEY (order_id)   REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

CREATE TABLE Payments (
    payment_id     INT PRIMARY KEY AUTO_INCREMENT,
    order_id       INT,
    payment_date   DATE,
    amount         DECIMAL(10,2),
    payment_method VARCHAR(50),
    payment_status VARCHAR(30),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

-- Audit table used by the trigger in 12_Triggers.sql
CREATE TABLE Product_Price_Audit (
    audit_id    INT PRIMARY KEY AUTO_INCREMENT,
    product_id  INT,
    old_price   DECIMAL(10,2),
    new_price   DECIMAL(10,2),
    changed_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

SHOW TABLES;
-- 03_Insert_Data.sql
USE ecommerce_db;

INSERT INTO Customers (customer_name, email, city, join_date) VALUES
('Rahul', 'rahul@gmail.com', 'Hyderabad', '2025-01-10'),
('Priya', 'priya@gmail.com', 'Bangalore', '2025-02-15'),
('Arjun', 'arjun@gmail.com', 'Chennai', '2025-03-20'),
('Sneha', 'sneha@gmail.com', 'Hyderabad', '2025-04-05'),
('Kiran', 'kiran@gmail.com', 'Mumbai', '2025-05-12'),
('Anjali', 'anjali@gmail.com', 'Bangalore', '2025-06-18'),
('Vijay', 'vijay@gmail.com', 'Pune', '2025-07-22'),
('Divya', 'divya@gmail.com', 'Chennai', '2025-08-09'),
('Rohit', 'rohit@gmail.com', 'Mumbai', '2025-09-14'),
('Meena', 'meena@gmail.com', 'Hyderabad', '2025-10-25');

INSERT INTO Products (product_name, category, price, stock) VALUES
('Laptop', 'Electronics', 55000, 10),
('Mobile', 'Electronics', 25000, 20),
('Headphones', 'Accessories', 2000, 50),
('Keyboard', 'Accessories', 1500, 30),
('Mouse', 'Accessories', 800, 40),
('Office Chair', 'Furniture', 7500, 15),
('Table', 'Furniture', 12000, 8),
('Smart Watch', 'Electronics', 5000, 25),
('Monitor', 'Electronics', 15000, 12),
('Backpack', 'Accessories', 1800, 35);

INSERT INTO Orders (customer_id, order_date, order_status) VALUES
(1, '2025-10-01', 'Delivered'),
(2, '2025-10-03', 'Delivered'),
(3, '2025-10-05', 'Shipped'),
(1, '2025-10-08', 'Delivered'),
(4, '2025-10-10', 'Cancelled'),
(5, '2025-10-12', 'Delivered'),
(6, '2025-10-15', 'Pending'),
(7, '2025-10-18', 'Delivered'),
(8, '2025-10-20', 'Shipped'),
(2, '2025-10-22', 'Delivered'),
(9, '2025-10-25', 'Pending'),
(10, '2025-10-28', 'Delivered'),
(3, '2025-11-01', 'Delivered'),
(5, '2025-11-05', 'Delivered'),
(1, '2025-11-10', 'Shipped');

INSERT INTO Order_Items (order_id, product_id, quantity) VALUES
(1, 1, 1), (1, 3, 2),
(2, 2, 1), (2, 5, 2),
(3, 4, 1), (3, 8, 1),
(4, 3, 1), (4, 10, 1),
(5, 6, 1),
(6, 7, 1), (6, 5, 2),
(7, 9, 1),
(8, 2, 1), (8, 3, 1),
(9, 10, 2),
(10, 1, 1), (10, 4, 1),
(11, 8, 1),
(12, 6, 1),
(13, 2, 1), (13, 3, 1),
(14, 9, 1), (14, 5, 1),
(15, 1, 1);

INSERT INTO Payments (order_id, payment_date, amount, payment_method, payment_status) VALUES
(1, '2025-10-01', 59000, 'UPI', 'Paid'),
(2, '2025-10-03', 26600, 'Card', 'Paid'),
(3, '2025-10-05', 6500, 'UPI', 'Paid'),
(4, '2025-10-08', 3800, 'Card', 'Paid'),
(5, '2025-10-10', 7500, 'UPI', 'Failed'),
(6, '2025-10-12', 13600, 'Net Banking', 'Paid'),
(7, '2025-10-15', 15000, 'UPI', 'Pending'),
(8, '2025-10-18', 27000, 'Card', 'Paid'),
(9, '2025-10-20', 3600, 'UPI', 'Paid'),
(10, '2025-10-22', 26500, 'Card', 'Paid'),
(11, '2025-10-25', 5000, 'UPI', 'Pending'),
(12, '2025-10-28', 7500, 'Net Banking', 'Paid'),
(13, '2025-11-01', 27000, 'UPI', 'Paid'),
(14, '2025-11-05', 15800, 'Card', 'Paid'),
(15, '2025-11-10', 55000, 'UPI', 'Pending');

-- Row count check (expected: 10, 10, 15, 24, 15)
SELECT 'Customers' AS tbl, COUNT(*) AS total_rows FROM Customers
UNION ALL SELECT 'Products', COUNT(*) FROM Products
UNION ALL SELECT 'Orders', COUNT(*) FROM Orders
UNION ALL SELECT 'Order_Items', COUNT(*) FROM Order_Items
UNION ALL SELECT 'Payments', COUNT(*) FROM Payments;
