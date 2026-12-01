-- 01_Basic_Queries.sql  (Questions 1-27)
USE ecommerce_db;

-- ===== Customer Analysis =====
-- Q1. All customer details
SELECT * FROM Customers;
-- Q2. Names and emails
SELECT customer_name, email FROM Customers;
-- Q3. Customers from Bangalore
SELECT * FROM Customers WHERE city = 'Bangalore';
-- Q4. Customers from Hyderabad
SELECT * FROM Customers WHERE city = 'Hyderabad';
-- Q5. Customers who joined after June 2025
SELECT * FROM Customers WHERE join_date > '2025-06-30';
-- Q6. Names starting with 'A'
SELECT * FROM Customers WHERE customer_name LIKE 'A%';
-- Q7. Gmail customers
SELECT * FROM Customers WHERE email LIKE '%gmail%';
-- Q8. Customers with NULL email
SELECT * FROM Customers WHERE email IS NULL;
-- Q9. Total customers
SELECT COUNT(*) AS total_customers FROM Customers;
-- Q10. Customers per city
SELECT city, COUNT(*) AS total_customers FROM Customers GROUP BY city;

-- ===== Product Analysis =====
-- Q11. All products
SELECT * FROM Products;
-- Q12. Price > 5000
SELECT * FROM Products WHERE price > 5000;
-- Q13. Price between 1000 and 10000
SELECT * FROM Products WHERE price BETWEEN 1000 AND 10000;
-- Q14. Stock < 20
SELECT * FROM Products WHERE stock < 20;
-- Q15. Electronics
SELECT * FROM Products WHERE category = 'Electronics';
-- Q16. Cheapest product
SELECT * FROM Products ORDER BY price ASC LIMIT 1;
-- Q17. Most expensive product
SELECT * FROM Products ORDER BY price DESC LIMIT 1;
-- Q18. Average price
SELECT ROUND(AVG(price), 2) AS avg_price FROM Products;
-- Q19. Total stock
SELECT SUM(stock) AS total_stock FROM Products;
-- Q20. Products by price (high to low)
SELECT * FROM Products ORDER BY price DESC;

-- ===== Order Analysis =====
-- Q21. All orders
SELECT * FROM Orders;
-- Q22. Delivered orders
SELECT * FROM Orders WHERE order_status = 'Delivered';
-- Q23. Cancelled orders
SELECT * FROM Orders WHERE order_status = 'Cancelled';
-- Q24. Total orders
SELECT COUNT(*) AS total_orders FROM Orders;
-- Q25. Orders in November 2025
SELECT * FROM Orders WHERE order_date >= '2025-11-01' AND order_date < '2025-12-01';
-- Q26. Orders by status
SELECT order_status, COUNT(*) AS total_orders FROM Orders GROUP BY order_status;
-- Q27. Customers with more than one order
SELECT customer_id, COUNT(*) AS total_orders
FROM Orders
GROUP BY customer_id
HAVING COUNT(*) > 1;
