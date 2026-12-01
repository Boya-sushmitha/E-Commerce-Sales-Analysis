-- 04_Joins.sql  (Questions 46-57)
USE ecommerce_db;

-- Q46. Customer names with order IDs
SELECT c.customer_name, o.order_id
FROM Customers c INNER JOIN Orders o ON c.customer_id = o.customer_id;

-- Q47. Customer names with order dates
SELECT c.customer_name, o.order_date
FROM Customers c INNER JOIN Orders o ON c.customer_id = o.customer_id
ORDER BY o.order_date;

-- Q48. Product names, prices and quantities ordered
SELECT p.product_name, p.price, oi.quantity
FROM Order_Items oi INNER JOIN Products p ON oi.product_id = p.product_id;

-- Q49. Order ID, customer name, order status
SELECT o.order_id, c.customer_name, o.order_status
FROM Orders o INNER JOIN Customers c ON o.customer_id = c.customer_id;

-- Q50. Customer, product and quantity purchased
SELECT c.customer_name, p.product_name, oi.quantity
FROM Customers c
JOIN Orders o       ON c.customer_id = o.customer_id
JOIN Order_Items oi ON o.order_id    = oi.order_id
JOIN Products p     ON oi.product_id = p.product_id
ORDER BY c.customer_name;

-- Q51. Customer names with payment amounts
SELECT c.customer_name, pay.amount, pay.payment_status
FROM Customers c
JOIN Orders o    ON c.customer_id = o.customer_id
JOIN Payments pay ON o.order_id   = pay.order_id;

-- Q52. Customers who never placed an order (LEFT JOIN)
SELECT c.customer_id, c.customer_name
FROM Customers c LEFT JOIN Orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- Q53. Products never ordered
SELECT p.product_id, p.product_name
FROM Products p LEFT JOIN Order_Items oi ON p.product_id = oi.product_id
WHERE oi.item_id IS NULL;

-- Q54. All customers with their orders (including customers without orders)
SELECT c.customer_name, o.order_id, o.order_date
FROM Customers c LEFT JOIN Orders o ON c.customer_id = o.customer_id;

-- Q55. All products with order details (including never-ordered products)
SELECT p.product_name, oi.order_id, oi.quantity
FROM Products p LEFT JOIN Order_Items oi ON p.product_id = oi.product_id;

-- Q56. Customers who purchased Electronics products
SELECT DISTINCT c.customer_name
FROM Customers c
JOIN Orders o       ON c.customer_id = o.customer_id
JOIN Order_Items oi ON o.order_id    = oi.order_id
JOIN Products p     ON oi.product_id = p.product_id
WHERE p.category = 'Electronics';

-- Q57. Order details along with payment status
SELECT o.order_id, o.order_date, o.order_status, pay.amount, pay.payment_status
FROM Orders o LEFT JOIN Payments pay ON o.order_id = pay.order_id;

-- ===== RIGHT JOIN example =====
SELECT o.order_id, c.customer_name
FROM Orders o RIGHT JOIN Customers c ON o.customer_id = c.customer_id;

-- ===== CROSS JOIN example (every customer x every product category) =====
SELECT c.customer_name, cat.category
FROM Customers c
CROSS JOIN (SELECT DISTINCT category FROM Products) cat
ORDER BY c.customer_name;

-- ===== SELF JOIN example (pairs of customers living in the same city) =====
SELECT a.customer_name AS customer_1, b.customer_name AS customer_2, a.city
FROM Customers a
JOIN Customers b ON a.city = b.city AND a.customer_id < b.customer_id
ORDER BY a.city;
