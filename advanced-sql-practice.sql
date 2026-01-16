drop table if exists orders;
drop table if exists customers;


create table customers (
 id int primary key auto_increment,
 first_name varchar(50),
 last_name varchar(50)
);

create table orders (
 id int primary key,
 customer_id int null,
 order_date date,
 total_amount decimal(10, 2),
 foreign key (customer_id) references customers(id)
);

insert into customers (id, first_name, last_name) values
(1, 'John', 'Doe'),
(2, 'Jane', 'Smith'),
(3, 'Alice', 'Smith'),
(4, 'Bob', 'Brown');

insert into orders (id, customer_id, order_date, total_amount) values
(1, 1, '2023-01-01', 100.00),
(2, 1, '2023-02-01', 150.00),
(3, 2, '2023-01-01', 200.00),
(4, 3, '2023-04-01', 250.00),
(5, 3, '2023-04-01', 300.00),
(6, NULL, '2023-04-01', 100.00);

SELECT * FROM customers;
SELECT * FROM orders;

-- use GROUP BY to find the total amount spent by each customer
-- sum each customer's total_amount then group table by customer_id
SELECT customer_id,
SUM(total_amount) AS total_spent
FROM orders
GROUP BY customer_id;

-- use GROUP BY to show total amount spent by each customer on each day
-- group first by customer_id then by ascending order_date
SELECT customer_id, order_date, SUM(total_amount) AS total_spent
FROM orders
GROUP BY customer_id, order_date;

-- use WHERE to filter rows before GROUP BY is applied
-- first sum the total_amount from orders only where each total_amount > 200, group by customer_id
SELECT customer_id, SUM(total_amount) AS total_spent
FROM orders
WHERE total_amount > 200
GROUP BY customer_id;

-- use HAVING to filter rows after GROUP BY is applied
-- first group by customer_id, then sum the total_amount per customer, display only total_amount > 200 (total spending across all orders)
SELECT customer_id, SUM(total_amount) AS total_spent
FROM orders
GROUP BY customer_id
HAVING SUM(total_amount) > 200;

-- use inner join to look up customer names from customer table and also show data from orders table
-- must have matching value in both tables, so null and id 1 do not match so will not show null
SELECT orders.id, customers.first_name, customers.last_name, orders.order_date, orders.total_amount
FROM orders
INNER JOIN customers ON orders.customer_id = customers.id;

-- use LEFT JOIN to include all rows from first table even if not matching
-- so return all rows from orders even if no matching customer
SELECT orders.id, customers.first_name, customers.last_name, orders.order_date, orders.total_amount
FROM orders
LEFT JOIN customers ON orders.customer_id = customers.id;

-- use RIGHT JOIN to include all rows from second table even if not matching
-- so return all rows from customers even if they have no orders
SELECT orders.id, customers.first_name, customers.last_name, orders.order_date, orders.total_amount
FROM orders
RIGHT JOIN customers ON orders.customer_id = customers.id;

-- use scalar subqueries to return a single type of value
SELECT id, order_date, total_amount
FROM orders
WHERE total_amount >= (SELECT AVG(total_amount) FROM orders);

-- use column subqueries to return multiple values (multiple rows but a single column)
-- used with IN, ANY, ALL
-- subquery returns the id for each person named 'Smith' ids=(2, 3)
-- then main query returns the select data where the customer_id from orders matches the id from customers
-- so returns all the 2,3 ids = 2,3 customer_id = all data from smiths
SELECT id, order_date, total_amount,customer_id
FROM orders
WHERE customer_id IN (SELECT id FROM customers WHERE last_name = 'Smith');

-- use table subquery to return multiple rows and columns
-- unnecessary query, can use SELECT order_date FROM orders; instead
SELECT order_date
FROM (SELECT id, order_date, total_amount FROM orders) AS
order_summary;
