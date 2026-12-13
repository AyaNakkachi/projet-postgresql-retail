-- =====================================================================
-- Script 2 : importation des CSV (à exécuter dans psql, pas dans DBeaver)
-- Remplacer le chemin par le dossier où vous avez extrait l'archive.
-- \copy lit les fichiers côté client : pas besoin d'être superuser.
-- L'ORDRE est important (respect des clés étrangères).
-- Alternative DBeaver : clic droit sur la table > Import Data > CSV
-- =====================================================================
\copy categories  FROM 'C:/retail/categories.csv'  WITH (FORMAT csv, HEADER true)
\copy suppliers   FROM 'C:/retail/suppliers.csv'   WITH (FORMAT csv, HEADER true)
\copy customers   FROM 'C:/retail/customers.csv'   WITH (FORMAT csv, HEADER true)
\copy stores      FROM 'C:/retail/stores.csv'      WITH (FORMAT csv, HEADER true)
\copy promotions  FROM 'C:/retail/promotions.csv'  WITH (FORMAT csv, HEADER true)
\copy employees   FROM 'C:/retail/employees.csv'   WITH (FORMAT csv, HEADER true)
\copy products    FROM 'C:/retail/products.csv'    WITH (FORMAT csv, HEADER true)
\copy orders      FROM 'C:/retail/orders.csv'      WITH (FORMAT csv, HEADER true)
\copy order_items FROM 'C:/retail/order_items.csv' WITH (FORMAT csv, HEADER true)
\copy payments    FROM 'C:/retail/payments.csv'    WITH (FORMAT csv, HEADER true)
\copy shipments   FROM 'C:/retail/shipments.csv'   WITH (FORMAT csv, HEADER true)
\copy returns     FROM 'C:/retail/returns.csv'     WITH (FORMAT csv, HEADER true)
