CREATE CATALOG IF NOT EXISTS raw;
CREATE SCHEMA IF NOT EXISTS raw.jaffle_shop;
CREATE SCHEMA IF NOT EXISTS raw.stripe;

CREATE OR REPLACE TABLE raw.jaffle_shop.customers AS
SELECT * FROM read_files('/Volumes/workspace/default/landing/jaffle_shop_customers.csv',
  format => 'csv', header => true, inferSchema => true);

CREATE OR REPLACE TABLE raw.jaffle_shop.orders AS
SELECT * FROM read_files('/Volumes/workspace/default/landing/jaffle_shop_orders.csv',
  format => 'csv', header => true, inferSchema => true);

CREATE OR REPLACE TABLE raw.stripe.payment AS
SELECT * FROM read_files('/Volumes/workspace/default/landing/stripe_payments.csv',
  format => 'csv', header => true, inferSchema => true);

SELECT 'customers' AS tbl, count(*) AS cnt FROM raw.jaffle_shop.customers
UNION ALL SELECT 'orders',  count(*) FROM raw.jaffle_shop.orders
UNION ALL SELECT 'payment', count(*) FROM raw.stripe.payment;


SELECT * FROM raw.stripe.payment LIMIT 5;
SELECT * FROM raw.jaffle_shop.customers LIMIT 5;
SELECT * FROM raw.jaffle_shop.orders LIMIT 5;