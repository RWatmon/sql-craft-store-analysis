-- A query that retrieves the full name and city of all customers
SELECT first_name, last_name, city FROM customers;

-- A query that retrieves all products with a price greater than 30,000 UGX
SELECT * FROM products WHERE price>30000;

-- A query that finds the total number of orders placed
SELECT COUNT (order_id) as Total_number_of_orders_made FROM orders;

-- A query that shows the order_id, the customer's first_name, and the product_name for every order.
SELECT orders.order_id,
       customers.first_name,
       products.product_name
FROM orders
INNER JOIN  customers
ON customers.customer_id = orders.customer_id
INNER JOIN products
ON products.product_id = orders.product_id;

-- A query that finds out how many orders each customer has placed. 
-- The result shows the customer's first_name and the total_orders they have made.
SELECT customers.first_name,
       COUNT(orders.order_id) 
FROM orders
INNER JOIN customers
ON customers.customer_id = orders.customer_id
GROUP BY customers.first_name;

-- A query that calculates the total revenue for each order line. 
-- The result includes the order_id, product_name, and a new column called total_price (which is quantity * price)
SELECT orders.order_id,
       products.product_name,
       orders.quantity * products.price as total_price
FROM orders
INNER JOIN products
ON products.product_id = orders.product_id;

-- The owner wants to know who their most valuable customers are. 
-- Write a single query that lists each customer's full name 
-- and the total amount of money they have spent in the store. 
-- Order the results so that the customer who has spent the most appears first.
SELECT customers.first_name,
       customers.last_name,
       SUM (orders.quantity * products.price) as total_amount_spent_by_customer
FROM orders
INNER JOIN customers
ON customers.customer_id = orders.customer_id
INNER JOIN products
ON products.product_id = orders.product_id
GROUP BY customers.first_name, customers.last_name
ORDER BY
total_amount_spent_by_customer DESC; 