create database k24_cntt1_ss06_kha2;
use k24_cntt1_ss06_kha2;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    full_name VARCHAR(255),
    city VARCHAR(255)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    status ENUM('pending', 'completed', 'cancelled'),
    total_amount DECIMAL(10,2)
);

INSERT INTO customers (customer_id, full_name, city) VALUES
(1, 'Nguyễn Văn An', 'Hà Nội'),
(2, 'Trần Thị Bình', 'TP.HCM'),
(3, 'Lê Văn Cường', 'Đà Nẵng'),
(4, 'Phạm Thị Dung', 'Hà Nội'),
(5, 'Hoàng Văn Em', 'Cần Thơ');

INSERT INTO orders (order_id, customer_id, order_date, status) VALUES
(101, 1, '2024-01-10', 'completed'),
(102, 1, '2024-01-15', 'pending'),
(103, 2, '2024-02-01', 'completed'),
(104, 3, '2024-02-05', 'cancelled'),
(105, 2, '2024-02-10', 'completed');

UPDATE orders SET total_amount = 3000000 WHERE order_id = 101;
UPDATE orders SET total_amount = 1500000 WHERE order_id = 102;
UPDATE orders SET total_amount = 7000000 WHERE order_id = 103;
UPDATE orders SET total_amount = 2000000 WHERE order_id = 104;
UPDATE orders SET total_amount = 5000000 WHERE order_id = 105;

SELECT 
    c.customer_id,
    c.full_name,
    SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.full_name;

SELECT 
    c.customer_id,
    c.full_name,
    MAX(o.total_amount) AS max_order_value
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.full_name;

SELECT 
    c.customer_id,
    c.full_name,
    SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.full_name
ORDER BY total_spent DESC;