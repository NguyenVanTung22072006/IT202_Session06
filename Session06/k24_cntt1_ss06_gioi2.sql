create database k24_cntt1_ss06_gioi2;
use k24_cntt1_ss06_gioi2;

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(255),
    price DECIMAL(10,2)
);

CREATE TABLE order_items (
    order_id INT,
    product_id INT,
    quantity INT
);

INSERT INTO products (product_id, product_name, price) VALUES
(1, 'Chuột máy tính', 200000),
(2, 'Bàn phím', 500000),
(3, 'Tai nghe', 800000),
(4, 'Màn hình', 3000000),
(5, 'Laptop', 15000000);

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(101, 1, 10),
(102, 2, 8),
(103, 3, 6),
(104, 4, 3),
(105, 5, 1);

SELECT 
    p.product_id,
    p.product_name,
    SUM(oi.quantity) AS total_sold
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name;

SELECT 
    p.product_id,
    p.product_name,
    SUM(oi.quantity * p.price) AS revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name;

SELECT 
    p.product_id,
    p.product_name,
    SUM(oi.quantity * p.price) AS revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
HAVING SUM(oi.quantity * p.price) > 5000000;