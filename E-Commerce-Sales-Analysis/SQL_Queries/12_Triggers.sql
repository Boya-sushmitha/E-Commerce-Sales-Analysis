-- 12_Triggers.sql  (Questions 105-107)
USE ecommerce_db;

DROP TRIGGER IF EXISTS Check_Product_Price_Insert;
DROP TRIGGER IF EXISTS Check_Product_Price_Update;
DROP TRIGGER IF EXISTS Check_Product_Stock_Insert;
DROP TRIGGER IF EXISTS Check_Product_Stock_Update;
DROP TRIGGER IF EXISTS Log_Product_Price_Change;

DELIMITER //

-- Q105. Prevent negative prices
CREATE TRIGGER Check_Product_Price_Insert
BEFORE INSERT ON Products FOR EACH ROW
BEGIN
    IF NEW.price < 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Product price cannot be negative';
    END IF;
END //

CREATE TRIGGER Check_Product_Price_Update
BEFORE UPDATE ON Products FOR EACH ROW
BEGIN
    IF NEW.price < 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Product price cannot be negative';
    END IF;
END //

-- Q106. Prevent negative stock
CREATE TRIGGER Check_Product_Stock_Insert
BEFORE INSERT ON Products FOR EACH ROW
BEGIN
    IF NEW.stock < 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Product stock cannot be negative';
    END IF;
END //

CREATE TRIGGER Check_Product_Stock_Update
BEFORE UPDATE ON Products FOR EACH ROW
BEGIN
    IF NEW.stock < 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Product stock cannot be negative';
    END IF;
END //

-- Q107. Log price changes in the audit table
CREATE TRIGGER Log_Product_Price_Change
AFTER UPDATE ON Products FOR EACH ROW
BEGIN
    IF OLD.price <> NEW.price THEN
        INSERT INTO Product_Price_Audit (product_id, old_price, new_price)
        VALUES (OLD.product_id, OLD.price, NEW.price);
    END IF;
END //

DELIMITER ;

-- ===== Test the triggers =====
-- 1) Price change gets logged (then restored, which is also logged):
UPDATE Products SET price = 56000 WHERE product_id = 1;
UPDATE Products SET price = 55000 WHERE product_id = 1;
SELECT * FROM Product_Price_Audit;

-- 2) These two should FAIL with an error (run them one at a time to see the message):
-- UPDATE Products SET price = -100 WHERE product_id = 1;
-- UPDATE Products SET stock = -5   WHERE product_id = 1;
