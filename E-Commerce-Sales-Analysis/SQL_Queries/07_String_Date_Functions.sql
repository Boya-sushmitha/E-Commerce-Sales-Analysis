-- 07_String_Date_Functions.sql  (Questions 71-82)
USE ecommerce_db;

-- ===== String functions =====
-- Q71. Uppercase names
SELECT UPPER(customer_name) AS name_upper FROM Customers;
-- Q72. Lowercase names
SELECT LOWER(customer_name) AS name_lower FROM Customers;
-- Q73. Length of each name
SELECT customer_name, LENGTH(customer_name) AS name_length FROM Customers;
-- Q74. First three characters of product names
SELECT product_name, SUBSTRING(product_name, 1, 3) AS short_name FROM Products;
-- Q75. Combine name and city
SELECT CONCAT(customer_name, ' - ', city) AS customer_city FROM Customers;
-- Q76. TRIM extra spaces
SELECT TRIM(customer_name) AS clean_name FROM Customers;

-- ===== Date functions =====
-- Q77. Current date
SELECT CURDATE() AS today;
-- Q78. Year from order date
SELECT order_id, YEAR(order_date) AS order_year FROM Orders;
-- Q79. Month from order date
SELECT order_id, MONTH(order_date) AS order_month, MONTHNAME(order_date) AS month_name FROM Orders;
-- Q80. Days between order date and payment date
SELECT o.order_id, o.order_date, p.payment_date,
       DATEDIFF(p.payment_date, o.order_date) AS days_to_pay
FROM Orders o JOIN Payments p ON o.order_id = p.order_id;
-- Q81. Orders placed in October 2025
SELECT * FROM Orders WHERE order_date BETWEEN '2025-10-01' AND '2025-10-31';
-- Q82. Monthly order counts
SELECT DATE_FORMAT(order_date, '%Y-%m') AS order_month, COUNT(*) AS total_orders
FROM Orders GROUP BY DATE_FORMAT(order_date, '%Y-%m') ORDER BY order_month;
