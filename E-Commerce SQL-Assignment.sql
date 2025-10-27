-- =============================================
-- DATA ANALYST INTERNSHIP - TASK 4
-- SQL for Data Analysis (PostgreSQL Version)
-- =============================================

-- STEP 1: Create Database
CREATE DATABASE ecommerce_db;

-- =============================================
-- STEP 2: Create Tables
-- =============================================

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(50),
    email VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(50),
    price NUMERIC(10,2)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date DATE,
    order_amount NUMERIC(10,2)
);

CREATE TABLE order_details (
    orderdetail_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT
);

-- =============================================
-- STEP 3: Insert Sample Data
-- =============================================

INSERT INTO customers (customer_name, email, city) VALUES
('Ritika', 'ritika@gmail.com', 'Delhi'),
('Amit', 'amit@gmail.com', 'Mumbai'),
('Sonia', 'sonia@gmail.com', 'Bangalore');

INSERT INTO products (product_name, category, price) VALUES
('Laptop', 'Electronics', 60000),
('Headphones', 'Electronics', 3000),
('Shoes', 'Fashion', 2500);

INSERT INTO orders (customer_id, order_date, order_amount) VALUES
(1, '2024-05-15', 63000),
(2, '2024-05-20', 3000),
(1, '2024-06-01', 2500);

INSERT INTO order_details (order_id, product_id, quantity) VALUES
(1, 1, 1),
(1, 2, 1),
(2, 2, 1),
(3, 3, 1);

-- =============================================
-- STEP 4: Analysis Queries
-- =============================================

--  View all customers
SELECT * FROM customers;

-- Total revenue per customer
SELECT c.customer_name, SUM(o.order_amount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_name
ORDER BY total_spent DESC;

-- Average product price
SELECT ROUND(AVG(price),2) AS avg_product_price FROM products;

-- Orders above ₹5000
SELECT * FROM orders WHERE order_amount > 5000;

-- Total quantity of each product sold
SELECT p.product_name, SUM(od.quantity) AS total_quantity
FROM products p
JOIN order_details od ON p.product_id = od.product_id
GROUP BY p.product_name;

-- Customers who spent above average
SELECT customer_name
FROM customers
WHERE customer_id IN (
    SELECT customer_id FROM orders
    GROUP BY customer_id
    HAVING SUM(order_amount) > (SELECT AVG(order_amount) FROM orders)
);

--Create a view for high-value customers
CREATE OR REPLACE VIEW high_value_customers AS
SELECT c.customer_name, SUM(o.order_amount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_name
HAVING SUM(o.order_amount) > 5000;

-- Show data from the view
SELECT * FROM high_value_customers;

-- Handle NULL values example
SELECT product_name, COALESCE(price, 0) AS safe_price FROM products;

-- Create an index for optimization
CREATE INDEX idx_customer_id ON orders(customer_id);
-- END OF SQL PROJECT FILE