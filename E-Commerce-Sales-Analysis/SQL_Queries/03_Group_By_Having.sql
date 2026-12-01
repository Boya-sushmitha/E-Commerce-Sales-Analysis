-- 03_Group_By_Having.sql  (Questions 36-45 + practice questions)
USE ecommerce_db;

-- Q36. Customers per city
SELECT city, COUNT(*) AS total_customers FROM Customers GROUP BY city;
-- Q37. Products per category
SELECT category, COUNT(*) AS total_products FROM Products GROUP BY category;
-- Q38. Average price per category
SELECT category, ROUND(AVG(price), 2) AS avg_price FROM Products GROUP BY category;
-- Q39. Stock per category
SELECT category, SUM(stock) AS total_stock FROM Products GROUP BY category;
-- Q40. Orders per status
SELECT order_status, COUNT(*) AS total_orders FROM Orders GROUP BY order_status;
-- Q41. Customers with more than one order
SELECT customer_id, COUNT(*) AS total_orders
FROM Orders GROUP BY customer_id HAVING COUNT(*) > 1;
-- Q42. Cities with more than two customers
SELECT city, COUNT(*) AS total_customers
FROM Customers GROUP BY city HAVING COUNT(*) > 2;
-- Q43. Categories with average price > 5000
SELECT category, ROUND(AVG(price), 2) AS avg_price
FROM Products GROUP BY category HAVING AVG(price) > 5000;
-- Q44. Payment methods with more than two transactions
SELECT payment_method, COUNT(*) AS transactions
FROM Payments GROUP BY payment_method HAVING COUNT(*) > 2;
-- Q45. Payment statuses with more than two transactions
SELECT payment_status, COUNT(*) AS transactions
FROM Payments GROUP BY payment_status HAVING COUNT(*) > 2;

-- ===== Extra practice =====
-- Max price per category
SELECT category, MAX(price) AS max_price FROM Products GROUP BY category;
-- Total quantity sold per product
SELECT product_id, SUM(quantity) AS total_qty FROM Order_Items GROUP BY product_id;
-- Total quantity per order
SELECT order_id, SUM(quantity) AS total_qty FROM Order_Items GROUP BY order_id;
-- Total payment amount per payment method
SELECT payment_method, SUM(amount) AS total_amount FROM Payments GROUP BY payment_method;
-- Payment methods with total PAID amount > 50,000
SELECT payment_method, SUM(amount) AS total_paid
FROM Payments WHERE payment_status = 'Paid'
GROUP BY payment_method HAVING SUM(amount) > 50000;
