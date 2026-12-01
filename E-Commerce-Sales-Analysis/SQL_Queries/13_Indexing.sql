-- 13_Indexing.sql  (Questions 108-111)
USE ecommerce_db;

-- Q108. Index on customer city
CREATE INDEX idx_customer_city ON Customers(city);
-- Q109. Index on order date
CREATE INDEX idx_order_date ON Orders(order_date);
-- Q110. Index on product category
CREATE INDEX idx_product_category ON Products(category);

-- Q111. Analyse a query with EXPLAIN (look at the "key" column)
EXPLAIN SELECT * FROM Customers WHERE city = 'Hyderabad';
EXPLAIN SELECT * FROM Orders WHERE order_date = '2025-10-01';

SHOW INDEX FROM Customers;

-- Remove an index (example)
-- DROP INDEX idx_customer_city ON Customers;
