-- =====================================================================
-- Mini-projet PostgreSQL - Partie 1 : Prise en main
-- Dataset : Retail Data Warehouse (12 tables)
-- Script 1 : création des tables, clés primaires et clés étrangères
-- A exécuter dans DBeaver, connecté à la base "retail_dw"
-- =====================================================================

DROP TABLE IF EXISTS returns, shipments, payments, order_items, orders,
                     employees, products, promotions, stores, customers,
                     suppliers, categories CASCADE;

-- ---------- Tables de référence (sans dépendance) ----------
CREATE TABLE categories (
    category_id   INTEGER      PRIMARY KEY,
    category_name VARCHAR(50)  NOT NULL
);

CREATE TABLE suppliers (
    supplier_id INTEGER      PRIMARY KEY,
    country     VARCHAR(50)  NOT NULL
);

CREATE TABLE customers (
    customer_id INTEGER      PRIMARY KEY,
    city        VARCHAR(50)  NOT NULL,
    signup_date DATE         NOT NULL
);

CREATE TABLE stores (
    store_id INTEGER      PRIMARY KEY,
    city     VARCHAR(50)  NOT NULL
);

CREATE TABLE promotions (
    promotion_id INTEGER  PRIMARY KEY,
    discount     INTEGER  NOT NULL CHECK (discount BETWEEN 0 AND 100)  -- en %
);

-- ---------- Tables dépendantes ----------
CREATE TABLE employees (
    employee_id INTEGER  PRIMARY KEY,
    store_id    INTEGER  NOT NULL REFERENCES stores(store_id),
    salary      INTEGER  NOT NULL CHECK (salary >= 0)
);

CREATE TABLE products (
    product_id  INTEGER        PRIMARY KEY,
    category_id INTEGER        NOT NULL REFERENCES categories(category_id),
    supplier_id INTEGER        NOT NULL REFERENCES suppliers(supplier_id),
    price       NUMERIC(10,2)  NOT NULL CHECK (price >= 0)
);

CREATE TABLE orders (
    order_id     INTEGER  PRIMARY KEY,
    customer_id  INTEGER  NOT NULL REFERENCES customers(customer_id),
    store_id     INTEGER  NOT NULL REFERENCES stores(store_id),
    order_date   DATE     NOT NULL,
    promotion_id INTEGER  NOT NULL REFERENCES promotions(promotion_id)
);

CREATE TABLE order_items (
    order_item_id INTEGER        PRIMARY KEY,
    order_id      INTEGER        NOT NULL REFERENCES orders(order_id),
    product_id    INTEGER        NOT NULL REFERENCES products(product_id),
    qty           SMALLINT       NOT NULL CHECK (qty > 0),
    price         NUMERIC(10,2)  NOT NULL CHECK (price >= 0)
);

CREATE TABLE payments (
    payment_id INTEGER        PRIMARY KEY,
    order_id   INTEGER        NOT NULL REFERENCES orders(order_id),
    amount     NUMERIC(12,2)  NOT NULL CHECK (amount >= 0)
);

CREATE TABLE shipments (
    shipment_id INTEGER      PRIMARY KEY,
    order_id    INTEGER      NOT NULL REFERENCES orders(order_id),
    status      VARCHAR(20)  NOT NULL
);

CREATE TABLE returns (
    return_id     INTEGER        PRIMARY KEY,
    order_item_id INTEGER        NOT NULL REFERENCES order_items(order_item_id),
    refund        NUMERIC(12,2)  NOT NULL CHECK (refund >= 0)
);
