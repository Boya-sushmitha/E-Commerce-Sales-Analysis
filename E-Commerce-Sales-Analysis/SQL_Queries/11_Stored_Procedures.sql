-- 11_Stored_Procedures.sql  (Questions 101-104)
USE ecommerce_db;

DROP PROCEDURE IF EXISTS GetAllCustomers;
DROP PROCEDURE IF EXISTS GetProductsByCategory;
DROP PROCEDURE IF EXISTS GetCustomerOrders;
DROP PROCEDURE IF EXISTS GetCustomerTotalSpending;

DELIMITER //

-- Q101. Display all customers
CREATE PROCEDURE GetAllCustomers()
BEGIN
    SELECT * FROM Customers;
END //

-- Q102. Products by category
CREATE PROCEDURE GetProductsByCategory(IN p_category VARCHAR(50))
BEGIN
    SELECT * FROM Products WHERE category = p_category;
END //

-- Q103. Orders of a customer
CREATE PROCEDURE GetCustomerOrders(IN p_customer_id INT)
BEGIN
    SELECT o.order_id, o.order_date, o.order_status
    FROM Orders o WHERE o.customer_id = p_customer_id;
END //

-- Q104. Total (Paid) spending of a customer
CREATE PROCEDURE GetCustomerTotalSpending(IN p_customer_id INT)
BEGIN
    SELECT c.customer_name, COALESCE(SUM(p.amount), 0) AS total_spending
    FROM Customers c
    LEFT JOIN Orders o   ON c.customer_id = o.customer_id
    LEFT JOIN Payments p ON o.order_id = p.order_id AND p.payment_status = 'Paid'
    WHERE c.customer_id = p_customer_id
    GROUP BY c.customer_id, c.customer_name;
END //

DELIMITER ;

-- Execute
CALL GetAllCustomers();
CALL GetProductsByCategory('Electronics');
CALL GetCustomerOrders(1);
CALL GetCustomerTotalSpending(1);
