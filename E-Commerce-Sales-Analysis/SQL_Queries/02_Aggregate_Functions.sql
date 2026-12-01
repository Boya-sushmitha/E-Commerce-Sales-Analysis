-- 02_Aggregate_Functions.sql  (Questions 28-35)
USE ecommerce_db;

-- Q28. Total customers
SELECT COUNT(*) AS total_customers FROM Customers;
-- Q29. Total product stock
SELECT SUM(stock) AS total_stock FROM Products;
-- Q30. Average product price
SELECT ROUND(AVG(price), 2) AS avg_price FROM Products;
-- Q31. Highest product price
SELECT MAX(price) AS highest_price FROM Products;
-- Q32. Lowest product price
SELECT MIN(price) AS lowest_price FROM Products;
-- Q33. Total payment amount (all statuses)
SELECT SUM(amount) AS total_payment_amount FROM Payments;
-- Q34. Highest payment amount
SELECT MAX(amount) AS highest_payment FROM Payments;
-- Q35. Average payment amount
SELECT ROUND(AVG(amount), 2) AS avg_payment FROM Payments;
