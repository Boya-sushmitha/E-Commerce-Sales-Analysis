-- 08_CTEs.sql  (Questions 83-87)  -- requires MySQL 8.0+
USE ecommerce_db;

-- Q83. Customers whose total (Paid) spending > 20,000
WITH CustomerSpending AS (
    SELECT o.customer_id, SUM(p.amount) AS total_spending
    FROM Orders o JOIN Payments p ON o.order_id = p.order_id
    WHERE p.payment_status = 'Paid'
    GROUP BY o.customer_id
)
SELECT c.customer_name, cs.total_spending
FROM CustomerSpending cs JOIN Customers c ON cs.customer_id = c.customer_id
WHERE cs.total_spending > 20000;

-- Q84. Top five products by quantity sold
WITH ProductSales AS (
    SELECT product_id, SUM(quantity) AS total_qty
    FROM Order_Items GROUP BY product_id
)
SELECT p.product_name, ps.total_qty
FROM ProductSales ps JOIN Products p ON ps.product_id = p.product_id
ORDER BY ps.total_qty DESC, p.product_name
LIMIT 5;

-- Q85. Revenue by category (items on orders with a Paid payment)
WITH PaidOrders AS (
    SELECT DISTINCT order_id FROM Payments WHERE payment_status = 'Paid'
)
SELECT p.category, SUM(oi.quantity * p.price) AS category_revenue
FROM PaidOrders po
JOIN Order_Items oi ON po.order_id = oi.order_id
JOIN Products p     ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY category_revenue DESC;

-- Q86. Customers with more than one order
WITH OrderCounts AS (
    SELECT customer_id, COUNT(*) AS total_orders FROM Orders GROUP BY customer_id
)
SELECT c.customer_name, oc.total_orders
FROM OrderCounts oc JOIN Customers c ON oc.customer_id = c.customer_id
WHERE oc.total_orders > 1;

-- Q87. Monthly revenue (Paid)
WITH MonthlyRevenue AS (
    SELECT DATE_FORMAT(payment_date, '%Y-%m') AS month, SUM(amount) AS revenue
    FROM Payments WHERE payment_status = 'Paid'
    GROUP BY DATE_FORMAT(payment_date, '%Y-%m')
)
SELECT * FROM MonthlyRevenue ORDER BY month;
