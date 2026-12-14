USE retail_analytics;

-- Demonstrates a transaction with rollback protection.
-- Run as a standalone test after loading the sample data.
START TRANSACTION;

-- Lock and check the product row before changing inventory.
SELECT stock_quantity
FROM products
WHERE product_id = 1
FOR UPDATE;

-- Example manual stock receipt.
UPDATE products
SET stock_quantity = stock_quantity + 5
WHERE product_id = 1;

INSERT INTO inventory_movements(product_id,movement_type,quantity,remarks)
VALUES(1,'IN',5,'Transaction demo stock receipt');

-- Use COMMIT to retain the changes, or ROLLBACK to undo them.
ROLLBACK;

-- Verify the original quantity is restored.
SELECT product_name, stock_quantity
FROM products
WHERE product_id = 1;
