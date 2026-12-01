-- 09_Window_Functions.sql  (Questions 88-96)  -- requires MySQL 8.0+
USE ecommerce_db;

-- Q88. Rank products by price (overall) - RANK, DENSE_RANK, ROW_NUMBER compared
SELECT product_name, price,
       RANK()       OVER (ORDER BY price DESC) AS price_rank,
       DENSE_RANK() OVER (ORDER BY price DESC) AS price_dense_rank,
       ROW_NUMBER() OVER (ORDER BY price DESC) AS row_num
FROM Products;

-- Q88b. Rank within each category
SELECT product_name, category, price,
       RANK() OVER (PARTITION BY category ORDER BY price DESC) AS product_rank
FROM Products;

-- Q89. Top three expensive products
SELECT * FROM (
    SELECT product_name, price, DENSE_RANK() OVER (ORDER BY price DESC) AS rnk
    FROM Products
) t WHERE rnk <= 3;

-- Q90. Rank customers by total (Paid) spending
WITH spend AS (
    SELECT o.customer_id, SUM(p.amount) AS total_spending
    FROM Orders o JOIN Payments p ON o.order_id = p.order_id
    WHERE p.payment_status = 'Paid'
    GROUP BY o.customer_id
)
SELECT c.customer_name, s.total_spending,
       RANK() OVER (ORDER BY s.total_spending DESC) AS spending_rank
FROM spend s JOIN Customers c ON s.customer_id = c.customer_id;

-- Q91. Highest-selling product (by quantity) in each category
WITH sales AS (
    SELECT p.category, p.product_name, SUM(oi.quantity) AS total_qty
    FROM Order_Items oi JOIN Products p ON oi.product_id = p.product_id
    GROUP BY p.category, p.product_name
),
ranked AS (
    SELECT *, RANK() OVER (PARTITION BY category ORDER BY total_qty DESC) AS rnk FROM sales
)
SELECT category, product_name, total_qty FROM ranked WHERE rnk = 1;

-- Q92. Running total of payments
SELECT payment_id, payment_date, amount,
       SUM(amount) OVER (ORDER BY payment_date, payment_id) AS running_total
FROM Payments;

-- Q93. Average product price by category using a window function
SELECT product_name, category, price,
       ROUND(AVG(price) OVER (PARTITION BY category), 2) AS category_avg_price
FROM Products;

-- Q94. Previous month's revenue using LAG()
WITH monthly AS (
    SELECT DATE_FORMAT(payment_date, '%Y-%m') AS month, SUM(amount) AS revenue
    FROM Payments WHERE payment_status = 'Paid'
    GROUP BY DATE_FORMAT(payment_date, '%Y-%m')
)
SELECT month, revenue,
       LAG(revenue) OVER (ORDER BY month) AS previous_month_revenue,
       ROUND((revenue - LAG(revenue) OVER (ORDER BY month)) / LAG(revenue) OVER (ORDER BY month) * 100, 2) AS growth_pct
FROM monthly;

-- Q95. Next month's revenue using LEAD()
WITH monthly AS (
    SELECT DATE_FORMAT(payment_date, '%Y-%m') AS month, SUM(amount) AS revenue
    FROM Payments WHERE payment_status = 'Paid'
    GROUP BY DATE_FORMAT(payment_date, '%Y-%m')
)
SELECT month, revenue, LEAD(revenue) OVER (ORDER BY month) AS next_month_revenue
FROM monthly;

-- Q96. Top two customers in each city by spending
WITH spend AS (
    SELECT c.customer_id, c.customer_name, c.city, COALESCE(SUM(p.amount), 0) AS total_spending
    FROM Customers c
    LEFT JOIN Orders o   ON c.customer_id = o.customer_id
    LEFT JOIN Payments p ON o.order_id = p.order_id AND p.payment_status = 'Paid'
    GROUP BY c.customer_id, c.customer_name, c.city
),
ranked AS (
    SELECT *, ROW_NUMBER() OVER (PARTITION BY city ORDER BY total_spending DESC) AS rn FROM spend
)
SELECT city, customer_name, total_spending FROM ranked WHERE rn <= 2 ORDER BY city, rn;
