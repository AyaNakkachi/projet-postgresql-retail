SELECT
    MIN(order_date) AS date_min,
    MAX(order_date) AS date_max,
    COUNT(*) AS total_commandes
FROM orders;

SELECT
    EXTRACT(YEAR FROM order_date) AS annee,
    COUNT(*) AS nombre_commandes
FROM orders
GROUP BY EXTRACT(YEAR FROM order_date)
ORDER BY annee;


CREATE TABLE orders_partitioned (
    LIKE orders INCLUDING DEFAULTS INCLUDING GENERATED
)
PARTITION BY RANGE (order_date);


CREATE TABLE orders_2020
PARTITION OF orders_partitioned
FOR VALUES FROM ('2020-01-01') TO ('2021-01-01');

CREATE TABLE orders_2021
PARTITION OF orders_partitioned
FOR VALUES FROM ('2021-01-01') TO ('2022-01-01');

CREATE TABLE orders_2022
PARTITION OF orders_partitioned
FOR VALUES FROM ('2022-01-01') TO ('2023-01-01');

CREATE TABLE orders_2023
PARTITION OF orders_partitioned
FOR VALUES FROM ('2023-01-01') TO ('2024-01-01');

CREATE TABLE orders_2024
PARTITION OF orders_partitioned
FOR VALUES FROM ('2024-01-01') TO ('2025-01-01');


INSERT INTO orders_partitioned
SELECT *
FROM orders;


SELECT
    c.relname AS partition_name
FROM pg_inherits i
JOIN pg_class c ON c.oid = i.inhrelid
JOIN pg_class p ON p.oid = i.inhparent
WHERE p.relname = 'orders_partitioned';

INSERT INTO orders_partitioned
SELECT *
FROM orders;


SELECT COUNT(*) AS total_partitioned
FROM orders_partitioned;


SELECT
    tableoid::regclass AS partition_name,
    COUNT(*) AS nombre_commandes
FROM orders_partitioned
GROUP BY tableoid
ORDER BY partition_name;

SELECT
    tableoid::regclass AS partition_name,
    COUNT(*) AS nombre_commandes
FROM orders_partitioned
GROUP BY tableoid
ORDER BY partition_name;

EXPLAIN ANALYZE
SELECT *
FROM orders_partitioned
WHERE order_date >= '2022-01-01'
  AND order_date < '2023-01-01';

SELECT
    (SELECT COUNT(*) FROM orders) AS original_count,
    (SELECT COUNT(*) FROM orders_partitioned) AS partitioned_count;

SELECT
    (SELECT COUNT(*) FROM orders) AS original_count,
    (SELECT COUNT(*) FROM orders_partitioned) AS partitioned_count;

SELECT
    parent.relname AS table_principale,
    child.relname AS partition_name
FROM pg_inherits
JOIN pg_class parent ON pg_inherits.inhparent = parent.oid
JOIN pg_class child ON pg_inherits.inhrelid = child.oid
WHERE parent.relname = 'orders_partitioned'5
ORDER BY child.relname;

SELECT
    parent.relname AS table_principale,
    child.relname AS partition_name
FROM pg_inherits
JOIN pg_class parent ON pg_inherits.inhparent = parent.oid
JOIN pg_class child ON pg_inherits.inhrelid = child.oid
WHERE parent.relname = 'orders_partitioned'
ORDER BY child.relname;