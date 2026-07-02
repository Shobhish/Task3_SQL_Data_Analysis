USE ecommerce_db;

-- SELECT
SELECT * FROM customers_sample LIMIT 10;

-- WHERE
SELECT *
FROM orders_sample
WHERE order_status = 'delivered';

-- ORDER BY
SELECT *
FROM payments_sample
ORDER BY payment_value DESC;

-- GROUP BY
SELECT order_status, COUNT(*) AS total_orders
FROM orders_sample
GROUP BY order_status;

-- INNER JOIN
SELECT c.customer_id, c.customer_city, o.order_status
FROM customers_sample c
INNER JOIN orders_sample o
ON c.customer_id = o.customer_id;

-- LEFT JOIN
SELECT c.customer_id, c.customer_city, o.order_status
FROM customers_sample c
LEFT JOIN orders_sample o
ON c.customer_id = o.customer_id;

-- SUM
SELECT SUM(payment_value) AS total_payment
FROM payments_sample;

-- AVG
SELECT AVG(payment_value) AS avg_payment
FROM payments_sample;

-- SUBQUERY
SELECT *
FROM payments_sample
WHERE payment_value > (
    SELECT AVG(payment_value)
    FROM payments_sample
);

-- VIEW
CREATE VIEW customer_orders AS
SELECT c.customer_id, c.customer_city, o.order_status
FROM customers_sample c
INNER JOIN orders_sample o
ON c.customer_id = o.customer_id;

SELECT * FROM customer_orders;

-- INDEX
CREATE INDEX idx_customer_id
ON orders_sample(customer_id(50));
