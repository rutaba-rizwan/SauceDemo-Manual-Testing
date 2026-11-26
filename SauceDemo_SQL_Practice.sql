
/*
PROJECT: SauceDemo SQL Testing
PURPOSE: SQL practice for QA testing
DATABASE: saucedemo_qa_db

IMPORTANT:
This is a mock e-commerce practice database.
It is NOT the actual SauceDemo production database.

The CREATE TABLE and INSERT statements below document
the setup already completed during practice.
Do not execute setup statements again on the existing database.
*/


-- ==========================================
-- SECTION 1: DATABASE
-- ==========================================

USE saucedemo_qa_db;


-- ==========================================
-- SECTION 2: TABLE STRUCTURE
-- ==========================================

/*
CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    city VARCHAR(50),
    created_at DATE
);

CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    order_status VARCHAR(30) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_details (
    order_detail_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
*/


-- ==========================================
-- SECTION 3: INSERT SAMPLE DATA
-- ==========================================

/*
Sample data was inserted during practical training.

CUSTOMERS:
Ali Khan, Sara Ahmed, Ahmed Raza,
Fatima Noor, Usman Malik.

PRODUCTS:
Sauce Labs Backpack
Sauce Labs Bike Light
Sauce Labs Bolt T-Shirt
Sauce Labs Fleece Jacket
Sauce Labs Onesie
Test.allTheThings() T-Shirt (Red)

ORDERS:
3 sample orders.

ORDER DETAILS:
5 sample order-detail records.
*/


-- ==========================================
-- SECTION 4: BASIC SELECT QUERIES
-- ==========================================

-- Display all customers
SELECT * FROM customers;

-- Display all products
SELECT * FROM products;

-- Display all orders
SELECT * FROM orders;

-- Display all order details
SELECT * FROM order_details;


-- ==========================================
-- SECTION 5: WHERE, ORDER BY
-- ==========================================

-- Find customers from Karachi
SELECT *
FROM customers
WHERE city = 'Karachi';

-- Sort products by price
SELECT *
FROM products
ORDER BY price ASC;

-- Products with price greater than 20
SELECT *
FROM products
WHERE price > 20;


-- ==========================================
-- SECTION 6: AND, OR, IN, BETWEEN, LIKE
-- ==========================================

SELECT *
FROM customers
WHERE city = 'Karachi' AND customer_name = 'Ali Khan';

SELECT *
FROM customers
WHERE city = 'Karachi' OR city = 'Lahore';

SELECT *
FROM customers
WHERE city IN ('Karachi', 'Lahore');

SELECT *
FROM products
WHERE price BETWEEN 10 AND 30;

SELECT *
FROM products
WHERE product_name LIKE '%Shirt%';


-- ==========================================
-- SECTION 7: AGGREGATE FUNCTIONS
-- ==========================================

SELECT COUNT(*) AS total_customers
FROM customers;

SELECT SUM(price) AS total_product_prices
FROM products;

SELECT AVG(price) AS average_product_price
FROM products;

SELECT MIN(price) AS lowest_price
FROM products;

SELECT MAX(price) AS highest_price
FROM products;


-- ==========================================
-- SECTION 8: GROUP BY AND HAVING
-- ==========================================

SELECT city, COUNT(*) AS total_customers
FROM customers
GROUP BY city;

SELECT city, COUNT(*) AS total_customers
FROM customers
GROUP BY city
HAVING COUNT(*) > 1;


-- ==========================================
-- SECTION 9: UPDATE AND DELETE
-- ==========================================

-- Examples already practiced:
-- UPDATE customers SET city = 'Karachi'
-- WHERE customer_id = 2;

-- DELETE FROM customers
-- WHERE customer_id = 6;

-- Always use WHERE carefully with UPDATE and DELETE.


-- ==========================================
-- SECTION 10: INNER JOIN
-- ==========================================

SELECT
    orders.order_id,
    customers.customer_name,
    orders.order_date,
    orders.order_status
FROM orders
INNER JOIN customers
ON orders.customer_id = customers.customer_id;


-- ==========================================
-- SECTION 11: LEFT JOIN
-- ==========================================

SELECT
    customers.customer_id,
    customers.customer_name,
    orders.order_id,
    orders.order_status
FROM customers
LEFT JOIN orders
ON customers.customer_id = orders.customer_id;


-- ==========================================
-- SECTION 12: THREE-TABLE JOIN
-- ==========================================

SELECT
    orders.order_id,
    customers.customer_name,
    products.product_name,
    order_details.quantity,
    order_details.unit_price
FROM orders
INNER JOIN customers
ON orders.customer_id = customers.customer_id
INNER JOIN order_details
ON orders.order_id = order_details.order_id
INNER JOIN products
ON order_details.product_id = products.product_id;


-- ==========================================
-- SECTION 13: ORDER TOTAL CALCULATION
-- ==========================================

SELECT
    order_id,
    SUM(quantity * unit_price) AS order_total
FROM order_details
GROUP BY order_id;


-- ==========================================
-- SECTION 14: SUBQUERY
-- ==========================================

SELECT product_name, price
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
);


-- ==========================================
-- SECTION 15: QA VALIDATION QUERIES
-- ==========================================

-- Check orders with invalid or missing customers
-- Expected: 0 rows

SELECT orders.order_id, orders.customer_id
FROM orders
LEFT JOIN customers
ON orders.customer_id = customers.customer_id
WHERE customers.customer_id IS NULL;


-- Check order details with invalid or missing products
-- Expected: 0 rows

SELECT order_details.order_detail_id,
       order_details.product_id
FROM order_details
LEFT JOIN products
ON order_details.product_id = products.product_id
WHERE products.product_id IS NULL;


-- Check zero or negative quantities
-- Expected: 0 rows

SELECT *
FROM order_details
WHERE quantity <= 0;


-- ==========================================
-- SECTION 16: COMPLETE ORDER SUMMARY
-- ==========================================

SELECT
    orders.order_id,
    customers.customer_name,
    COUNT(order_details.order_detail_id) AS total_items,
    SUM(order_details.quantity) AS total_quantity,
    SUM(order_details.quantity * order_details.unit_price) AS order_total
FROM orders
INNER JOIN customers
ON orders.customer_id = customers.customer_id
INNER JOIN order_details
ON orders.order_id = order_details.order_id
GROUP BY orders.order_id, customers.customer_name;


-- ==========================================
-- END OF SQL PRACTICE PROJECT
-- ==========================================
