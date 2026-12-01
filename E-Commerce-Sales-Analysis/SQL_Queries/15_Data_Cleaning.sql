-- 15_Data_Cleaning.sql  (Data quality checks)
-- Each check should return ZERO rows if the data is clean.
USE ecommerce_db;

-- 1. Duplicate customer emails
SELECT email, COUNT(*) AS cnt FROM Customers GROUP BY email HAVING COUNT(*) > 1;
-- 2. Customers with missing email
SELECT * FROM Customers WHERE email IS NULL OR TRIM(email) = '';
-- 3. Products with missing names
SELECT * FROM Products WHERE product_name IS NULL OR TRIM(product_name) = '';
-- 4. Products with negative prices
SELECT * FROM Products WHERE price < 0;
-- 5. Products with negative stock
SELECT * FROM Products WHERE stock < 0;
-- 6. Orders without a valid customer
SELECT o.* FROM Orders o LEFT JOIN Customers c ON o.customer_id = c.customer_id WHERE c.customer_id IS NULL;
-- 7. Payments without a valid order
SELECT p.* FROM Payments p LEFT JOIN Orders o ON p.order_id = o.order_id WHERE o.order_id IS NULL;
-- 8. Duplicate payment records (same order, date, amount, method)
SELECT order_id, payment_date, amount, payment_method, COUNT(*) AS cnt
FROM Payments GROUP BY order_id, payment_date, amount, payment_method HAVING COUNT(*) > 1;
-- 9. Orders without payment records
SELECT o.* FROM Orders o LEFT JOIN Payments p ON o.order_id = p.order_id WHERE p.payment_id IS NULL;
-- 10. Invalid order statuses
SELECT * FROM Orders WHERE order_status NOT IN ('Delivered', 'Shipped', 'Pending', 'Cancelled');

-- ===== BONUS CHECK: payment amount vs. value of the items in the order =====
-- Returns orders where the payment does not match SUM(quantity * price).
SELECT o.order_id,
       p.amount AS payment_amount,
       SUM(oi.quantity * pr.price) AS items_total
FROM Orders o
JOIN Payments p     ON o.order_id = p.order_id
JOIN Order_Items oi ON o.order_id = oi.order_id
JOIN Products pr    ON oi.product_id = pr.product_id
GROUP BY o.order_id, p.amount
HAVING p.amount <> SUM(oi.quantity * pr.price);
-- The sample data has ONE mismatch: order 10 was paid 26500 but its items total 56500.
-- How to correct it (uncomment to apply):
-- UPDATE Payments SET amount = 56500 WHERE order_id = 10;

-- ===== How to correct the other problems (if they ever appear) =====
-- Missing email      -> ask the customer / set a placeholder, add NOT NULL later
-- Negative price/stock -> UPDATE to the correct value; the triggers in 12_Triggers.sql prevent new ones
-- Duplicate payments -> keep the lowest payment_id: DELETE p1 FROM Payments p1 JOIN Payments p2
--                       ON p1.order_id = p2.order_id AND p1.payment_date = p2.payment_date
--                       AND p1.amount = p2.amount AND p1.payment_id > p2.payment_id;
-- Invalid status     -> UPDATE to a valid status
