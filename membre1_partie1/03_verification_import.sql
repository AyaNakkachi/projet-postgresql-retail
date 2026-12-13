-- =====================================================================
-- Script 3 : vérification du nombre de lignes importées
-- Attendu : categories 30, suppliers 200, customers 50000, stores 100,
-- promotions 50, employees 1000, products 10000, orders 300000,
-- order_items 600000, payments 300000, shipments 300000, returns 30000
-- =====================================================================
SELECT 'categories'  AS table_name, COUNT(*) AS nb_lignes, 30     AS attendu FROM categories  UNION ALL
SELECT 'suppliers',   COUNT(*), 200    FROM suppliers   UNION ALL
SELECT 'customers',   COUNT(*), 50000  FROM customers   UNION ALL
SELECT 'stores',      COUNT(*), 100    FROM stores      UNION ALL
SELECT 'promotions',  COUNT(*), 50     FROM promotions  UNION ALL
SELECT 'employees',   COUNT(*), 1000   FROM employees   UNION ALL
SELECT 'products',    COUNT(*), 10000  FROM products    UNION ALL
SELECT 'orders',      COUNT(*), 300000 FROM orders      UNION ALL
SELECT 'order_items', COUNT(*), 600000 FROM order_items UNION ALL
SELECT 'payments',    COUNT(*), 300000 FROM payments    UNION ALL
SELECT 'shipments',   COUNT(*), 300000 FROM shipments   UNION ALL
SELECT 'returns',     COUNT(*), 30000  FROM returns
ORDER BY nb_lignes DESC;

-- Liste des clés primaires
SELECT tc.table_name, kcu.column_name AS cle_primaire
FROM information_schema.table_constraints tc
JOIN information_schema.key_column_usage kcu
  ON tc.constraint_name = kcu.constraint_name AND tc.table_schema = kcu.table_schema
WHERE tc.constraint_type = 'PRIMARY KEY' AND tc.table_schema = 'public'
ORDER BY tc.table_name;

-- Liste des clés étrangères (relations entre tables)
SELECT tc.table_name        AS table_enfant,
       kcu.column_name      AS colonne_fk,
       ccu.table_name       AS table_parent,
       ccu.column_name      AS colonne_pk
FROM information_schema.table_constraints tc
JOIN information_schema.key_column_usage kcu
  ON tc.constraint_name = kcu.constraint_name AND tc.table_schema = kcu.table_schema
JOIN information_schema.constraint_column_usage ccu
  ON ccu.constraint_name = tc.constraint_name AND ccu.table_schema = tc.table_schema
WHERE tc.constraint_type = 'FOREIGN KEY' AND tc.table_schema = 'public'
ORDER BY tc.table_name, kcu.column_name;
