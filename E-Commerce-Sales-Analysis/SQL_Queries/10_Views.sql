-- 10_Views.sql  (Questions 97-100)
USE ecommerce_db;

-- Q97. Customer Order Details View
CREATE OR REPLACE VIEW Customer_Order_Details AS
SELECT c.customer_name, o.order_id, o.order_date, o.order_status
FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id;

-- Q98. Product Sales View
CREATE OR REPLACE VIEW Product_Sales AS
SELECT p.product_id, p.product_name, p.category,
       COALESCE(SUM(oi.quantity), 0) AS total_qty_sold,
       COALESCE(SUM(oi.quantity * p.price), 0) AS total_sales_value
FROM Products p LEFT JOIN Order_Items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name, p.category;

-- Q99. Monthly Revenue View (Paid payments)
CREATE OR REPLACE VIEW Monthly_Revenue AS
SELECT DATE_FORMAT(payment_date, '%Y-%m') AS month, SUM(amount) AS revenue
FROM Payments WHERE payment_status = 'Paid'
GROUP BY DATE_FORMAT(payment_date, '%Y-%m');

-- Q100. Customer Spending View (Paid payments)
CREATE OR REPLACE VIEW Customer_Spending AS
SELECT c.customer_id, c.customer_name, c.city,
       COALESCE(SUM(p.amount), 0) AS total_spending
FROM Customers c
LEFT JOIN Orders o   ON c.customer_id = o.customer_id
LEFT JOIN Payments p ON o.order_id = p.order_id AND p.payment_status = 'Paid'
GROUP BY c.customer_id, c.customer_name, c.city;

-- Use the views
SELECT * FROM Customer_Order_Details;
SELECT * FROM Product_Sales;
SELECT * FROM Monthly_Revenue ORDER BY month;
SELECT * FROM Customer_Spending ORDER BY total_spending DESC;
