USE retail_analytics;

INSERT INTO stores (store_name, city, state) VALUES
('Downtown Store','Puducherry','Puducherry'),
('Central Store','Chennai','Tamil Nadu'),
('Lake View Store','Coimbatore','Tamil Nadu');

INSERT INTO employees (store_id, employee_name, role, hire_date) VALUES
(1,'Arun Kumar','Sales Executive','2023-06-10'),
(1,'Meena Ravi','Store Manager','2022-02-15'),
(2,'Karthik S','Sales Executive','2024-01-05'),
(2,'Divya M','Sales Executive','2023-11-20'),
(3,'Rahul P','Store Manager','2021-08-01');

INSERT INTO customers (customer_name,email,phone,city,registered_on) VALUES
('Ananya','ananya@example.com','9000000001','Puducherry','2024-01-10'),
('Bharath','bharath@example.com','9000000002','Chennai','2024-02-14'),
('Charan','charan@example.com','9000000003','Coimbatore','2024-03-01'),
('Deepa','deepa@example.com','9000000004','Puducherry','2024-04-12'),
('Ezhil','ezhil@example.com','9000000005','Chennai','2024-05-25'),
('Farah','farah@example.com','9000000006','Villupuram','2024-06-18'),
('Gokul','gokul@example.com','9000000007','Coimbatore','2024-07-09'),
('Harini','harini@example.com','9000000008','Puducherry','2024-08-22');

INSERT INTO suppliers (supplier_name,contact_email) VALUES
('TechSource','sales@techsource.example'),
('HomeNeeds','contact@homeneeds.example'),
('StyleHub','orders@stylehub.example');

INSERT INTO categories (category_name) VALUES
('Electronics'),('Home Appliances'),('Accessories'),('Stationery');

INSERT INTO products (category_id,supplier_id,product_name,unit_price,stock_quantity,reorder_level) VALUES
(1,1,'Wireless Mouse',599.00,45,10),
(1,1,'Mechanical Keyboard',2499.00,18,5),
(1,1,'USB-C Hub',1299.00,8,10),
(2,2,'Electric Kettle',1499.00,22,8),
(2,2,'Mixer Grinder',3299.00,6,8),
(3,3,'Laptop Sleeve',799.00,30,10),
(3,3,'Bluetooth Earbuds',1899.00,12,8),
(4,2,'Notebook Pack',199.00,100,20),
(4,2,'Desk Organizer',349.00,14,10),
(1,1,'Webcam',2199.00,4,6);

INSERT INTO sales_orders (customer_id,store_id,employee_id,order_date,order_status,payment_method) VALUES
(1,1,1,'2025-01-05 10:15:00','PAID','UPI'),
(2,2,3,'2025-01-08 12:30:00','SHIPPED','CARD'),
(3,3,5,'2025-02-02 15:10:00','PAID','CASH'),
(1,1,1,'2025-02-17 11:00:00','SHIPPED','UPI'),
(4,1,2,'2025-03-04 17:45:00','PAID','CARD'),
(5,2,4,'2025-03-18 09:20:00','CANCELLED','UPI'),
(6,2,3,'2025-04-01 14:05:00','PAID','NET_BANKING'),
(7,3,5,'2025-04-15 16:40:00','SHIPPED','CARD'),
(8,1,2,'2025-05-03 13:25:00','PAID','UPI'),
(2,2,4,'2025-05-19 18:00:00','PAID','CARD');

INSERT INTO order_items (order_id,product_id,quantity,unit_price,discount_percent) VALUES
(1,1,2,599,0),(1,8,3,199,5),
(2,2,1,2499,10),(2,6,1,799,0),
(3,4,1,1499,0),(3,9,2,349,0),
(4,7,1,1899,5),(4,3,1,1299,0),
(5,5,1,3299,8),(5,8,5,199,0),
(6,10,1,2199,0),
(7,1,1,599,0),(7,6,2,799,10),
(8,2,1,2499,5),(8,7,2,1899,0),
(9,8,10,199,0),(9,9,1,349,0),
(10,3,2,1299,5),(10,4,1,1499,0);

INSERT INTO inventory_movements (product_id,movement_type,quantity,remarks) VALUES
(1,'IN',20,'Opening stock receipt'),
(2,'IN',10,'Supplier restock'),
(3,'IN',15,'Supplier restock'),
(5,'OUT',2,'Damaged stock'),
(10,'ADJUSTMENT',-1,'Physical stock correction');
