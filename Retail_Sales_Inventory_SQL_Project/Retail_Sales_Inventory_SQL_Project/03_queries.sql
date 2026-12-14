USE retail_analytics;

-- 1. List products with their category and supplier.
SELECT p.product_name, c.category_name, s.supplier_name, p.unit_price
FROM products p
JOIN categories c ON p.category_id = c.category_id
JOIN suppliers s ON p.supplier_id = s.supplier_id
ORDER BY c.category_name, p.product_name;

-- 2. Revenue by order (cancelled orders excluded).
SELECT o.order_id, o.order_date,
       ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount_percent/100)),2) AS order_total
FROM sales_orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status <> 'CANCELLED'
GROUP BY o.order_id, o.order_date
ORDER BY order_total DESC;

-- 3. Total revenue by store.
SELECT st.store_name,
       ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount_percent/100)),2) AS revenue
FROM stores st
JOIN sales_orders o ON st.store_id = o.store_id
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status IN ('PAID','SHIPPED')
GROUP BY st.store_id, st.store_name
ORDER BY revenue DESC;

-- 4. Best-selling products by quantity.
SELECT p.product_name, SUM(oi.quantity) AS units_sold
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
JOIN sales_orders o ON oi.order_id = o.order_id
WHERE o.order_status IN ('PAID','SHIPPED')
GROUP BY p.product_id, p.product_name
ORDER BY units_sold DESC;

-- 5. Customers who have placed more than one order.
SELECT c.customer_name, COUNT(o.order_id) AS order_count
FROM customers c
JOIN sales_orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 1;

-- 6. Products below their reorder level.
SELECT product_name, stock_quantity, reorder_level
FROM products
WHERE stock_quantity <= reorder_level
ORDER BY stock_quantity;

-- 7. Monthly sales trend.
SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS sales_month,
       ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount_percent/100)),2) AS revenue
FROM sales_orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status IN ('PAID','SHIPPED')
GROUP BY DATE_FORMAT(o.order_date,'%Y-%m')
ORDER BY sales_month;

-- 8. Customers whose spending is above average customer spending.
SELECT customer_name, total_spent
FROM vw_customer_purchase_summary
WHERE total_spent > (SELECT AVG(total_spent) FROM vw_customer_purchase_summary)
ORDER BY total_spent DESC;

-- 9. Rank products by revenue using a window function.
SELECT product_name, revenue,
       DENSE_RANK() OVER (ORDER BY revenue DESC) AS revenue_rank
FROM (
    SELECT p.product_name,
           SUM(oi.quantity * oi.unit_price * (1 - oi.discount_percent/100)) AS revenue
    FROM products p
    JOIN order_items oi ON p.product_id = oi.product_id
    JOIN sales_orders o ON oi.order_id = o.order_id
    WHERE o.order_status IN ('PAID','SHIPPED')
    GROUP BY p.product_id, p.product_name
) product_revenue;

-- 10. Store performance by payment method.
SELECT st.store_name, o.payment_method, COUNT(DISTINCT o.order_id) AS orders_count
FROM stores st
JOIN sales_orders o ON st.store_id = o.store_id
WHERE o.order_status <> 'CANCELLED'
GROUP BY st.store_name, o.payment_method
ORDER BY st.store_name, orders_count DESC;

-- 11. Employees and the number of orders they handled (including zero).
SELECT e.employee_name, st.store_name, COUNT(o.order_id) AS orders_handled
FROM employees e
JOIN stores st ON e.store_id = st.store_id
LEFT JOIN sales_orders o ON e.employee_id = o.employee_id
GROUP BY e.employee_id, e.employee_name, st.store_name
ORDER BY orders_handled DESC;

-- 12. Products never sold.
SELECT p.product_name
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
WHERE oi.product_id IS NULL;
