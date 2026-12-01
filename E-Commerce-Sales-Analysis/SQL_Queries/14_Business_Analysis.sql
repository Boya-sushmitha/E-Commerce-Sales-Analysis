-- 14_Business_Analysis.sql  (15 final analysis tasks)
-- Rule: revenue = payments with payment_status = 'Paid' (Pending/Failed are NOT revenue).
-- Payments are 1 per order, so we never join Order_Items when summing payment amounts (avoids double counting).
USE ecommerce_db;

-- 1. Total revenue from successful payments
SELECT SUM(amount) AS total_revenue FROM Payments WHERE payment_status = 'Paid';

-- 2. Top 5 highest-spending customers
SELECT c.customer_name, SUM(p.amount) AS total_spent
FROM Customers c
JOIN Orders o   ON c.customer_id = o.customer_id
JOIN Payments p ON o.order_id = p.order_id
WHERE p.payment_status = 'Paid'
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC
LIMIT 5;

-- 3. Top 5 best-selling products (by quantity)
SELECT p.product_name, SUM(oi.quantity) AS total_qty_sold
FROM Order_Items oi JOIN Products p ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_qty_sold DESC, p.product_name
LIMIT 5;

-- 4. Monthly revenue
SELECT DATE_FORMAT(payment_date, '%Y-%m') AS month, SUM(amount) AS revenue
FROM Payments WHERE payment_status = 'Paid'
GROUP BY DATE_FORMAT(payment_date, '%Y-%m') ORDER BY month;

-- 5. Highest-revenue product category (items on orders that have a Paid payment)
SELECT p.category, SUM(oi.quantity * p.price) AS category_revenue
FROM Order_Items oi
JOIN Products p ON oi.product_id = p.product_id
WHERE oi.order_id IN (SELECT order_id FROM Payments WHERE payment_status = 'Paid')
GROUP BY p.category
ORDER BY category_revenue DESC
LIMIT 1;

-- 6. Repeat customers
SELECT c.customer_name, COUNT(o.order_id) AS total_orders
FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 1;

-- 7. Customers who never purchased anything
SELECT c.customer_name
FROM Customers c LEFT JOIN Orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- 8. Products with zero sales
SELECT p.product_name
FROM Products p LEFT JOIN Order_Items oi ON p.product_id = oi.product_id
WHERE oi.item_id IS NULL;

-- 9. Average order value (Paid orders)
SELECT ROUND(AVG(amount), 2) AS avg_order_value FROM Payments WHERE payment_status = 'Paid';

-- 10. Most popular payment method (by number of transactions)
SELECT payment_method, COUNT(*) AS transactions
FROM Payments GROUP BY payment_method ORDER BY transactions DESC LIMIT 1;

-- 11. Total orders by month
SELECT DATE_FORMAT(order_date, '%Y-%m') AS month, COUNT(*) AS total_orders
FROM Orders GROUP BY DATE_FORMAT(order_date, '%Y-%m') ORDER BY month;

-- 12. Cancelled orders
SELECT o.order_id, c.customer_name, o.order_date
FROM Orders o JOIN Customers c ON o.customer_id = c.customer_id
WHERE o.order_status = 'Cancelled';

-- 13. Revenue by payment method
SELECT payment_method, SUM(amount) AS revenue
FROM Payments WHERE payment_status = 'Paid'
GROUP BY payment_method ORDER BY revenue DESC;

-- 14. Highest-revenue month
SELECT DATE_FORMAT(payment_date, '%Y-%m') AS month, SUM(amount) AS revenue
FROM Payments WHERE payment_status = 'Paid'
GROUP BY DATE_FORMAT(payment_date, '%Y-%m')
ORDER BY revenue DESC LIMIT 1;

-- 15. Customers contributing the most revenue (with % share of total)
SELECT c.customer_name,
       SUM(p.amount) AS revenue,
       ROUND(SUM(p.amount) * 100 / (SELECT SUM(amount) FROM Payments WHERE payment_status = 'Paid'), 2) AS pct_of_total
FROM Customers c
JOIN Orders o   ON c.customer_id = o.customer_id
JOIN Payments p ON o.order_id = p.order_id
WHERE p.payment_status = 'Paid'
GROUP BY c.customer_id, c.customer_name
ORDER BY revenue DESC;
