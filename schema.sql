CREATE DATABASE retail_store;
USE retail_store;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(50),
    email VARCHAR(100)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers VALUES
(1,'Rohit Sharma','Delhi','rohit@gmail.com'),
(2,'Anjali Verma','Mumbai','anjali@gmail.com'),
(3,'Aman Gupta','Bangalore','aman@gmail.com');

INSERT INTO products VALUES
(101,'Mobile A','Electronics',15000),
(102,'Laptop B','Electronics',55000),
(103,'Shirt C','Clothing',1200),
(104,'Shoes D','Footwear',2500);

INSERT INTO orders VALUES
(1001,1,'2024-01-05'),
(1002,2,'2024-01-06'),
(1003,3,'2024-01-07');

INSERT INTO order_items VALUES
(1,1001,101,2),
(2,1001,103,3),
(3,1002,102,1),
(4,1003,104,2),
(5,1003,101,1);