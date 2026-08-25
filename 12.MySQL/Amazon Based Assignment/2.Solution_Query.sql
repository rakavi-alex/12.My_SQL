-- Assignment Questions:
-- 1. List all customers who have made purchases of more than $80.
SELECT a.user_id,
       a.first_name,
       a.email,
       SUM(o.total_amount) AS total_purchase
FROM amazon a
JOIN orders o
ON a.user_id = o.user_id
GROUP BY a.user_id, a.first_name, a.email
HAVING SUM(o.total_amount) > 80;

-- 2. Retrieve all orders placed in the last 30 days along with the customer name and email.

SELECT o.order_id,
       o.order_date,
       a.first_name,
       a.email
FROM orders o
JOIN amazon a
ON o.user_id = a.user_id
WHERE o.order_date >= CURDATE() - INTERVAL 280 DAY;

-- 3. Find the average product price for each category.

SELECT category,
       AVG(price) AS average_price
FROM products
GROUP BY category;

-- 4. List all customers who have purchased a product from the category Electronics. 

SELECT DISTINCT
       a.user_id,
       a.first_name,
       a.email
FROM amazon a
JOIN orders o
ON a.user_id = o.user_id
JOIN order_details od
ON o.order_id = od.order_id
JOIN products p
ON od.product_id = p.product_id
WHERE p.category = 'Electronics';

-- 5.Find the total number of products sold and the total revenue generated for each product.

SELECT p.name,
       SUM(od.quantity) AS total_sold,
       SUM(od.quantity * p.price) AS total_revenue
FROM products p
JOIN order_details od
ON p.product_id = od.product_id
GROUP BY p.name;

-- 6.Update the price of all products in the Books category, increasing it by 10%.
SET SQL_SAFE_UPDATES = 0;
UPDATE products
SET price = price * 1.10
WHERE category = 'Books';

-- 7. Remove all orders that were placed before 2020.

DELETE FROM order_details
WHERE order_id IN (
    SELECT order_id
    FROM orders
    WHERE order_date < '2020-01-01'
);
DELETE FROM orders
WHERE order_date < '2020-01-01';

-- 8.Write a query to fetch the order details, including customer name, product name, and quantity for orders placed on 2024-05-01.

SELECT a.first_name AS customer_name,
       p.name AS product_name,
       od.quantity
FROM amazon a
JOIN orders o
    ON a.user_id = o.user_id
JOIN order_details od
    ON o.order_id = od.order_id
JOIN products p
    ON od.product_id = p.product_id
WHERE o.order_date = '2024-05-01';

-- 9. Fetch all customers and the total number of orders they have placed.

SELECT a.first_name,
       COUNT(o.order_id) AS total_orders
FROM amazon a
LEFT JOIN orders o
ON a.user_id = o.user_id
GROUP BY a.first_name;

-- 10. Retrieve the average rating for all products in the Electronics category.

ALTER TABLE products
ADD rating DECIMAL(2,1);

SELECT AVG(rating) AS average_rating
FROM products
WHERE category = 'Electronics';

-- 11.List all customers who purchased more than 1 units of any product, including the product name and total quantity purchased.

SELECT a.first_name AS customer_name,
       p.name AS product_name,
       SUM(od.quantity) AS total_quantity
FROM amazon a
JOIN orders o
ON a.user_id = o.user_id
JOIN order_details od
ON o.order_id = od.order_id
JOIN products p
ON od.product_id = p.product_id
GROUP BY a.first_name, p.name
HAVING SUM(od.quantity) > 1;
