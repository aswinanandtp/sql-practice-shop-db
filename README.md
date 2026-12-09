# SQL Practice: shop_db

A beginner-friendly MySQL project built while learning SQL in the Data Analyst course at Luminar Technolab.

## Database
`shop_db` has 3 tables:
- **customers**: customer_id, name, city, joined_date
- **products**: product_id, product_name, category, price
- **orders**: order_id, customer_id, product_id, quantity, order_date (foreign keys to customers and products)

## What's covered (25 questions, 7 topics)
1. Retrieving data: SELECT, DISTINCT
2. Filtering and sorting: WHERE, ORDER BY, IN, LIKE, BETWEEN
3. Managing records: INSERT, UPDATE, DELETE
4. Aggregate functions: COUNT, SUM, AVG, MIN, MAX
5. GROUP BY and HAVING
6. Joins: INNER, LEFT, RIGHT, and a FULL JOIN built with UNION
7. Subqueries: above-average price, customers with no orders, highest-priced product

Each query has its question written as a comment above it.

## Tools
MySQL Workbench 8.0

## How to run
Open `shop_db_sql_practice.sql` in MySQL Workbench and run the whole script. It creates the database, tables and sample data, then runs all 25 queries. It is safe to run more than once.

## Next
Exploratory Data Analysis (EDA) with Python and SQL on a real dataset.
