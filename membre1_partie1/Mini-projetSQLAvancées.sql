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

SELECT tc.table_name, kcu.column_name AS cle_primaire
FROM information_schema.table_constraints tc
JOIN information_schema.key_column_usage kcu
  ON tc.constraint_name = kcu.constraint_name AND tc.table_schema = kcu.table_schema
WHERE tc.constraint_type = 'PRIMARY KEY' AND tc.table_schema = 'public'
ORDER BY tc.table_name;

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


-- Q1. Les 10 premiers clients
SELECT * FROM customers ORDER BY customer_id ASC LIMIT 10;

-- Q2. Les 10 dernières commandes (les plus récentes)
SELECT * FROM orders ORDER BY order_date DESC, order_id DESC LIMIT 10;


-- Q3. Produits disponibles
-- (la table products n'a ni nom ni stock : on affiche catégorie et fournisseur)
SELECT p.product_id, c.category_name, s.country AS pays_fournisseur, p.price
FROM products p
JOIN categories c ON c.category_id = p.category_id
JOIN suppliers  s ON s.supplier_id = p.supplier_id
ORDER BY p.product_id
LIMIT 20;

-- Nombre total de produits :
SELECT COUNT(*) AS nb_produits FROM products;

-- Q4. Commandes avec les informations des clients (JOIN)
SELECT o.order_id, o.order_date, o.customer_id,
       c.city AS ville_client, c.signup_date AS date_inscription
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
ORDER BY o.order_id
LIMIT 20;

-- Q5a. Nombre de commandes
SELECT COUNT(*) AS nb_commandes FROM orders;


-- Q5b. Montant total des ventes (somme des paiements)
SELECT COUNT(*) AS nb_paiements, SUM(amount) AS montant_total_ventes FROM payments;


-- Q5c. Contrôle : chiffre d'affaires recalculé depuis les lignes de commande
SELECT SUM(qty * price) AS ca_brut_lignes_commande FROM order_items;

-- Q5d. Bonus : ventes par année
SELECT EXTRACT(YEAR FROM o.order_date)::int AS annee,
       COUNT(DISTINCT o.order_id) AS nb_commandes,
       SUM(p.amount)              AS montant_ventes
FROM orders o JOIN payments p ON p.order_id = o.order_id
GROUP BY 1 ORDER BY 1;



