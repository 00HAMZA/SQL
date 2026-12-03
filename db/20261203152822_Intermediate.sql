-- migrate:up
-- GROUP BY AND HAVING
SELECT customer_id, COUNT(*) FROM orders GROUP BY customer_id HAVING COUNT(*) > 1;
SELECT customer_id, SUM(amount) FROM orders WHERE amount > 50 GROUP BY customer_id HAVING SUM(amount) > 200;


--subqueries (a query inside a query)
SELECT * FROM products WHERE price (SELECT AVG(price) FROM products)
-- migrate:down

