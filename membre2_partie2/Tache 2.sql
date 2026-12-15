

EXPLAIN ANALYZE
SELECT *
FROM orders
WHERE customer_id = 1;


EXPLAIN ANALYZE
SELECT *
FROM order_items
WHERE order_id = 100;


EXPLAIN ANALYZE
SELECT *
FROM payments
WHERE order_id = 100;


CREATE INDEX idx_orders_customer
ON orders(customer_id);

CREATE INDEX idx_order_items_order
ON order_items(order_id);

CREATE INDEX idx_payments_order
ON payments(order_id);


ANALYZE orders;
ANALYZE order_items;
ANALYZE payments;

EXPLAIN ANALYZE
SELECT *
FROM orders
WHERE customer_id = 1;

EXPLAIN ANALYZE
SELECT *
FROM order_items
WHERE order_id = 100;

EXPLAIN ANALYZE
SELECT *
FROM payments
WHERE order_id = 100;


