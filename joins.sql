CREATE DATABASE joindb;
use joindb;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    amount INT,
    customer_id INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

desc orders;
INSERT INTO customers (customer_id, name, city) VALUES
(1, 'Arun', 'Chennai'),
(2, 'Priya', 'Madurai'),
(3, 'Kumar', 'Coimbatore'),
(4, 'Divya', 'Trichy'),
(5, 'Rahul', 'Salem');
SELECT * FROM customers;
INSERT INTO orders (order_id, product_name, amount, customer_id) VALUES
(101, 'Laptop', 55000, 1),
(102, 'Mobile', 20000, 2),
(103, 'Headphones', 2500, 3),
(104, 'Keyboard', 1200, 4),
(105, 'Mouse', 700, 1);
SELECT customers.name, orders.product_name, orders.amount
FROM customers
INNER JOIN orders
ON customers.customer_id = orders.customer_id;
SELECT customers.name, orders.product_name, orders.amount
FROM customers
LEFT JOIN orders
ON customers.customer_id = orders.customer_id;
