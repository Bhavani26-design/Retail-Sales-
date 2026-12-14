USE retail_analytics;

CREATE OR REPLACE VIEW vw_monthly_sales AS
SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS sales_month,
       COUNT(DISTINCT o.order_id) AS total_orders,
       ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount_percent/100)),2) AS revenue
FROM sales_orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status IN ('PAID','SHIPPED')
GROUP BY DATE_FORMAT(o.order_date,'%Y-%m');

CREATE OR REPLACE VIEW vw_product_stock_status AS
SELECT product_id, product_name, stock_quantity, reorder_level,
       CASE WHEN stock_quantity <= reorder_level THEN 'REORDER' ELSE 'SUFFICIENT' END AS stock_status
FROM products
WHERE is_active = TRUE;

CREATE OR REPLACE VIEW vw_customer_purchase_summary AS
SELECT c.customer_id, c.customer_name,
       COUNT(DISTINCT o.order_id) AS total_orders,
       COALESCE(ROUND(SUM(
           CASE WHEN o.order_status IN ('PAID','SHIPPED')
           THEN oi.quantity * oi.unit_price * (1 - oi.discount_percent/100)
           ELSE 0 END
       ),2),0) AS total_spent
FROM customers c
LEFT JOIN sales_orders o ON c.customer_id = o.customer_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.customer_name;

DELIMITER //
CREATE PROCEDURE sp_customer_order_history(IN p_customer_id INT)
BEGIN
    SELECT o.order_id, o.order_date, o.order_status,
           ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount_percent/100)),2) AS order_total
    FROM sales_orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.customer_id = p_customer_id
    GROUP BY o.order_id, o.order_date, o.order_status
    ORDER BY o.order_date DESC;
END //

CREATE TRIGGER trg_prevent_insufficient_stock
BEFORE INSERT ON order_items
FOR EACH ROW
BEGIN
    DECLARE available_stock INT;
    SELECT stock_quantity INTO available_stock
    FROM products WHERE product_id = NEW.product_id FOR UPDATE;
    IF available_stock < NEW.quantity THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient stock for this order item';
    END IF;
END //

CREATE TRIGGER trg_reduce_stock_after_order_item
AFTER INSERT ON order_items
FOR EACH ROW
BEGIN
    UPDATE products
    SET stock_quantity = stock_quantity - NEW.quantity
    WHERE product_id = NEW.product_id;
    INSERT INTO inventory_movements(product_id,movement_type,quantity,remarks)
    VALUES(NEW.product_id,'OUT',NEW.quantity,CONCAT('Order item #',NEW.order_item_id));
END //
DELIMITER ;

-- Example procedure call:
-- CALL sp_customer_order_history(1);
-- Example views:
-- SELECT * FROM vw_monthly_sales;
-- SELECT * FROM vw_product_stock_status;
-- SELECT * FROM vw_customer_purchase_summary;
