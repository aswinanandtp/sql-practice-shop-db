
CREATE DATABASE IF NOT EXISTS shop_db;
USE shop_db;

DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name        VARCHAR(50) NOT NULL,
    city        VARCHAR(50),
    joined_date DATE
);

CREATE TABLE products (
    product_id   INT PRIMARY KEY,
    product_name VARCHAR(50) NOT NULL,
    category     VARCHAR(30),
    price        DECIMAL(10,2)
);

CREATE TABLE orders (
    order_id    INT PRIMARY KEY,
    customer_id INT,
    product_id  INT,
    quantity    INT,
    order_date  DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id)  REFERENCES products(product_id)
);

INSERT INTO customers VALUES
(1, 'Arun',   'Kochi',      '2026-01-10'),
(2, 'Meera',  'Bangalore',  '2026-02-15'),
(3, 'Rahul',  'Chennai',    '2026-03-05'),
(4, 'Sneha',  'Kochi',      '2026-03-20'),
(5, 'Vishnu', 'Bangalore',  '2026-04-11'),
(6, 'Anjali', 'Trivandrum', '2026-05-02');

INSERT INTO products VALUES
(101, 'Laptop',     'Electronics', 55000.00),
(102, 'Headphones', 'Electronics',  2500.00),
(103, 'Notebook',   'Stationery',     60.00),
(104, 'Pen Pack',   'Stationery',    120.00),
(105, 'Backpack',   'Accessories',  1800.00),
(106, 'Desk Lamp',  'Accessories',   950.00);

INSERT INTO orders VALUES
(1001, 1, 101, 1, '2026-06-01'),
(1002, 1, 103, 5, '2026-06-03'),
(1003, 2, 102, 2, '2026-06-05'),
(1004, 3, 105, 1, '2026-06-08'),
(1005, 2, 104, 10,'2026-06-10'),
(1006, 4, 102, 1, '2026-06-12'),
(1007, 5, 101, 1, '2026-06-15'),
(1008, 4, 103, 20,'2026-06-18'),
(1009, 3, 102, 3, '2026-06-20'),
(1010, 1, 105, 2, '2026-06-22'),
(1011, 5, 104, 4, '2026-06-25'),
(1012, 2, 103, 8, '2026-06-28');


-- ---------- TOPIC 1: Retrieving data (SELECT, DISTINCT) ----------

-- Q1. Show all the details of every customer.
SELECT * FROM customers;

-- Q2. Show only the name and city of each customer.
SELECT name, city FROM customers;

-- Q3. List the different cities our customers come from (no repeats).
SELECT DISTINCT city FROM customers;


-- ---------- TOPIC 2: Filtering and sorting ----------

-- Q4. Find all customers who live in Kochi.
SELECT * FROM customers
WHERE city = 'Kochi';

-- Q5. Show products that cost more than 1000, most expensive first.
SELECT product_name, price
FROM products
WHERE price > 1000
ORDER BY price DESC;

-- Q6. Show products in the Stationery or Accessories category (IN).
SELECT product_name, category, price
FROM products
WHERE category IN ('Stationery', 'Accessories');

-- Q7. Find customers whose name starts with the letter A (LIKE).
SELECT * FROM customers
WHERE name LIKE 'A%';

-- Q8. Show orders placed between 10 June and 20 June 2026 (BETWEEN).
SELECT * FROM orders
WHERE order_date BETWEEN '2026-06-10' AND '2026-06-20';


-- ---------- TOPIC 3: Managing records (INSERT, UPDATE, DELETE) ----------

-- Q9. Add a new customer: Kiran from Mysore, joined 30 June 2026.
INSERT INTO customers (customer_id, name, city, joined_date)
VALUES (7, 'Kiran', 'Mysore', '2026-06-30');
SELECT * FROM customers;

-- Q10. Kiran has moved to Hyderabad. Update his city.
UPDATE customers
SET city = 'Hyderabad'
WHERE customer_id = 7;
SELECT * FROM customers;

-- Q11. Kiran has left. Delete his record.
DELETE FROM customers
WHERE customer_id = 7;
SELECT * FROM customers;


-- ---------- TOPIC 4: Aggregate functions ----------

-- Q12. How many orders have been placed in total?
SELECT COUNT(*) AS total_orders FROM orders;

-- Q13. How many items have been sold in total?
SELECT SUM(quantity) AS total_items_sold FROM orders;

-- Q14. What is the average price of all products?
SELECT AVG(price) AS average_price FROM products;

-- Q15. What are the cheapest and the most expensive product prices?
SELECT MIN(price) AS cheapest_price,
       MAX(price) AS highest_price
FROM products;


-- ---------- TOPIC 5: GROUP BY and HAVING ----------

-- Q16. How many customers are there in each city?
SELECT city, COUNT(*) AS total_customers
FROM customers
GROUP BY city;

-- Q17. What is the average product price in each category?
SELECT category, ROUND(AVG(price), 2) AS avg_price
FROM products
GROUP BY category;

-- Q18. Which products have sold more than 10 units in total?
SELECT product_id, SUM(quantity) AS total_quantity
FROM orders
GROUP BY product_id
HAVING SUM(quantity) > 10;


-- ---------- TOPIC 6: Joins ----------

-- Q19. (INNER JOIN) Show each order with the customer name and product name.
SELECT o.order_id, c.name AS customer, p.product_name, o.quantity
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
INNER JOIN products  p ON o.product_id  = p.product_id;

-- Q20. (LEFT JOIN) Show all customers and their orders,
--      including customers who have not ordered anything.
SELECT c.name, o.order_id
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id;

-- Q21. (RIGHT JOIN) Show all products and their orders,
--      including products that were never ordered.
SELECT p.product_name, o.order_id
FROM orders o
RIGHT JOIN products p ON o.product_id = p.product_id;

-- Q22. (FULL JOIN) Show all customers and all orders, matched or not.
--      MySQL has no FULL JOIN, so we use LEFT JOIN + UNION + RIGHT JOIN.
SELECT c.name, o.order_id
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
UNION
SELECT c.name, o.order_id
FROM customers c
RIGHT JOIN orders o ON c.customer_id = o.customer_id;


-- ---------- TOPIC 7: Subqueries ----------

-- Q23. Which products cost more than the average product price?
SELECT product_name, price
FROM products
WHERE price > (SELECT AVG(price) FROM products);

-- Q24. Which customers have never placed an order?
SELECT name
FROM customers
WHERE customer_id NOT IN (SELECT customer_id FROM orders);

-- Q25. Which product has the highest price?
SELECT product_name, price
FROM products
WHERE price = (SELECT MAX(price) FROM products);
