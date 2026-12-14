# Retail Sales & Inventory Analytics Database

## Project overview
A MySQL database project for a multi-store retail business. It manages customers, employees, stores, suppliers, product categories, inventory, sales orders and order items. It also supports business analysis through reusable views and analytical SQL queries.

## Tech stack
- MySQL 8.0+
- SQL: DDL, DML, joins, subqueries, aggregate functions, CTE/window-function concepts
- Views, stored procedures, triggers, indexes and transactions

## Database relationship overview
- One store has many employees and sales orders.
- One customer can place many sales orders.
- One employee can handle many sales orders.
- One category contains many products.
- One supplier can supply many products.
- One sales order contains many order items.
- One product can appear in many order items and inventory movements.

## How to run (MySQL Workbench)
1. Install MySQL Server 8.0+ and open MySQL Workbench.
2. Connect to your local MySQL instance.
3. Open and execute `01_schema.sql` first.
4. Execute `02_sample_data.sql` to insert the demo records.
5. Execute `04_views_procedures_triggers.sql` to create views, procedure and triggers.
6. Execute `03_queries.sql` to explore the analytics queries.
7. Optionally execute `05_transaction_demo.sql` to test COMMIT/ROLLBACK behavior. It intentionally ends with ROLLBACK, so the demo change is undone.

Run each file in the order above. The schema script drops and recreates project tables, so do not rerun it if you need to preserve data.

## Included SQL concepts
- Relational schema design with primary and foreign keys
- Constraints: NOT NULL, UNIQUE, CHECK and ENUM
- INNER JOIN and LEFT JOIN
- GROUP BY, HAVING and aggregate functions
- Subqueries and views
- Window function: DENSE_RANK()
- Stored procedure for customer order history
- Trigger-based stock validation and inventory updates
- Indexes for order date, customer and inventory lookup
- Transactions with row locking and rollback

## Suggested demo queries
```sql
USE retail_analytics;
SELECT * FROM vw_monthly_sales;
SELECT * FROM vw_product_stock_status;
SELECT * FROM vw_customer_purchase_summary;
CALL sp_customer_order_history(1);
```

## Resume-ready project entry
**Retail Sales & Inventory Analytics Database | MySQL**
- Designed a normalized relational database for multi-store retail operations, managing customers, products, suppliers, inventory and sales orders.
- Developed analytical SQL queries using multi-table joins, subqueries, aggregations and window functions to identify revenue trends, top-selling products and customer spending.
- Implemented reusable views, a stored procedure, indexes and triggers for reporting, order-history retrieval and stock validation.
- Demonstrated transaction handling with row locking and rollback to maintain inventory consistency.

## Notes
This is a portfolio/demo database with synthetic sample data. It is not a production payment or inventory system. The trigger logic applies when new order items are inserted; for a production system, order cancellation, updates and multi-item order processing should be handled in a fully transactional stored procedure or application service.
