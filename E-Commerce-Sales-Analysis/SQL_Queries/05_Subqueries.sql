-- 05_Subqueries.sql  (Questions 58-66)
USE ecommerce_db;

-- Q58. Products priced above the average price
SELECT * FROM Products WHERE price > (SELECT AVG(price) FROM Products);

-- Q59. Most expensive product
SELECT * FROM Products WHERE price = (SELECT MAX(price) FROM Products);

-- Q60. Customers who placed at least one order
SELECT * FROM Customers WHERE customer_id IN (SELECT customer_id FROM Orders);

-- Q61. Customers who never placed an order
SELECT * FROM Customers WHERE customer_id NOT IN (SELECT customer_id FROM Orders);

-- Q62. Products priced above the average of their own category
SELECT p.product_name, p.category, p.price
FROM Products p
WHERE p.price > (SELECT AVG(p2.price) FROM Products p2 WHERE p2.category = p.category);

-- Q63. Orders whose payment amount is above the average payment amount
SELECT order_id, amount FROM Payments WHERE amount > (SELECT AVG(amount) FROM Payments);

-- Q64. Customers with more orders than the average orders per customer
SELECT customer_id, COUNT(*) AS total_orders
FROM Orders
GROUP BY customer_id
HAVING COUNT(*) > (SELECT AVG(cnt) FROM (SELECT COUNT(*) AS cnt FROM Orders GROUP BY customer_id) t);

-- Q65. Second-highest product price
SELECT MAX(price) AS second_highest_price
FROM Products WHERE price < (SELECT MAX(price) FROM Products);

-- Q66. Highest-priced product in each category
SELECT product_name, category, price
FROM Products p
WHERE price = (SELECT MAX(price) FROM Products WHERE category = p.category);
