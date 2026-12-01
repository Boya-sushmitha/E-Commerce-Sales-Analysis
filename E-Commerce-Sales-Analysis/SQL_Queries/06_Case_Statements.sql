-- 06_Case_Statements.sql  (Questions 67-70)
USE ecommerce_db;

-- Q67. Price category
SELECT product_name, price,
    CASE
        WHEN price > 30000 THEN 'Expensive'
        WHEN price >= 10000 THEN 'Medium'
        ELSE 'Affordable'
    END AS price_category
FROM Products;

-- Q68. Customer segment by total spending (Paid payments only)
SELECT c.customer_name,
       COALESCE(SUM(pay.amount), 0) AS total_spending,
       CASE
           WHEN COALESCE(SUM(pay.amount), 0) > 50000 THEN 'Premium'
           WHEN COALESCE(SUM(pay.amount), 0) >= 20000 THEN 'Regular'
           ELSE 'Basic'
       END AS customer_segment
FROM Customers c
LEFT JOIN Orders o     ON c.customer_id = o.customer_id
LEFT JOIN Payments pay ON o.order_id = pay.order_id AND pay.payment_status = 'Paid'
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spending DESC;

-- Q69. Stock level
SELECT product_name, stock,
    CASE
        WHEN stock = 0 THEN 'Out of Stock'
        WHEN stock < 10 THEN 'Low Stock'
        WHEN stock <= 30 THEN 'Medium Stock'
        ELSE 'High Stock'
    END AS stock_level
FROM Products;

-- Q70. Order status with meaningful descriptions
SELECT order_id, order_status,
    CASE order_status
        WHEN 'Delivered' THEN 'Order delivered to customer'
        WHEN 'Shipped'   THEN 'Order is on the way'
        WHEN 'Pending'   THEN 'Order is awaiting processing'
        WHEN 'Cancelled' THEN 'Order was cancelled'
        ELSE 'Unknown status'
    END AS status_description
FROM Orders;
