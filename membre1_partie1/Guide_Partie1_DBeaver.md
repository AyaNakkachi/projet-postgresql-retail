# Partie 1 — Prise en main de la base (Membre 1)

## 1. Dataset : contenu vérifié
12 fichiers CSV, 1 591 392 lignes de données au total (hors en-têtes). Aucune valeur nulle, aucune clé en double, **aucune ligne orpheline** (toutes les clés étrangères sont valides).

| Table | Lignes | Colonnes | Clé primaire |
|---|---|---|---|
| categories | 30 | category_id, category_name | category_id |
| suppliers | 200 | supplier_id, country | supplier_id |
| customers | 50 000 | customer_id, city, signup_date | customer_id |
| stores | 100 | store_id, city | store_id |
| promotions | 50 | promotion_id, discount | promotion_id |
| employees | 1 000 | employee_id, store_id, salary | employee_id |
| products | 10 000 | product_id, category_id, supplier_id, price | product_id |
| orders | 300 000 | order_id, customer_id, store_id, order_date, promotion_id | order_id |
| order_items | 600 000 | order_item_id, order_id, product_id, qty, price | order_item_id |
| payments | 300 000 | payment_id, order_id, amount | payment_id |
| shipments | 300 000 | shipment_id, order_id, status | shipment_id |
| returns | 30 000 | return_id, order_item_id, refund | return_id |

## 2. Relations (clés étrangères)
- orders → customers, stores, promotions
- order_items → orders, products
- products → categories, suppliers
- payments → orders ; shipments → orders
- returns → order_items
- employees → stores

Table centrale : **orders** (1 commande = N lignes `order_items`, 1 paiement, 1 expédition).

## 3. Étapes dans DBeaver
1. **Créer la base** : connexion PostgreSQL > clic droit sur *Databases* > *Create New Database* > nom `retail_dw`. Puis clic droit sur la base > *SQL Editor* > *New SQL script*.
2. **Créer les tables** : ouvrir `01_creation_tables.sql`, tout sélectionner, `Alt+X` (Execute script).
3. **Importer les CSV** (deux options) :
   - *Option A – DBeaver* : actualiser (F5) le schéma `public` > clic droit sur la table > **Import Data** > CSV > choisir le fichier > vérifier que « Header » est bien reconnu > Terminer. **Respecter l'ordre** du script `02_import_donnees.sql` (categories, suppliers, customers, stores, promotions, employees, products, orders, order_items, payments, shipments, returns), sinon les clés étrangères bloquent l'import. Pour les grosses tables (`order_items`, `orders`…), augmenter la taille de batch (ex. 10 000) dans les paramètres d'import.
   - *Option B – psql* (plus rapide) : adapter le chemin dans `02_import_donnees.sql` et lancer `psql -d retail_dw -f 02_import_donnees.sql`.
4. **Vérifier** : exécuter `03_verification_import.sql` (comptages + liste des PK/FK).
5. **Requêtes** : exécuter `04_requetes_prise_en_main.sql` requête par requête (`Ctrl+Entrée`) et faire une capture d'écran de chaque résultat.
6. **Diagramme** : clic droit sur la base > *View Diagram* (ou onglet *ER Diagram* d'une table) pour la capture des relations.

## 4. Choix des types de données
- Identifiants → `INTEGER` ; `qty` → `SMALLINT` (valeurs 1 à 4).
- Prix, montants, remboursements → `NUMERIC` (exact, jamais `FLOAT` pour de l'argent).
- Dates → `DATE` ; textes courts → `VARCHAR(n)`.
- Contraintes `NOT NULL` et `CHECK` ajoutées pour garantir la qualité des données.

## 5. Résultats obtenus (testés sur PostgreSQL 16)
- Comptages : tous conformes au tableau ci-dessus.
- **Q1** : clients 1 à 10 (villes Mumbai, Bangalore, Pune, Delhi).
- **Q2** : les commandes les plus récentes datent du 2024-01-01 (dernière date du jeu de données).
- **Q3** : 10 000 produits ; la table n'a ni nom ni stock, on affiche donc catégorie, pays du fournisseur et prix.
- **Q4** : JOIN `orders` ⋈ `customers` (ville du client + date d'inscription).
- **Q5** : **300 000 commandes** ; **montant total des ventes = 3 018 080 810** (somme de `payments.amount`).

## 6. Remarques à mentionner dans le rapport
- Il n'existe pas de colonne « montant » dans `orders` : le montant des ventes est calculé via `payments.amount`. Le calcul alternatif `SUM(qty * price)` sur `order_items` donne 3 827 746 136 (brut, avant promotions) ; l'écart vient des remises et du caractère synthétique des données.
- Le dataset est synthétique : certains clients ont une `signup_date` postérieure à leur première commande. Ce n'est pas une erreur d'import, c'est une incohérence du jeu de données d'origine.
- « Produits disponibles » : aucune colonne de stock n'existe, donc tous les produits de la table sont considérés comme disponibles.
- Les noms de tables/colonnes utilisés sont ceux des CSV : à partager tels quels avec les Membres 2 et 3.
