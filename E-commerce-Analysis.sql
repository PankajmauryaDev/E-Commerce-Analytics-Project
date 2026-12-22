SELECT * FROM olist_customers_dataset
LIMIT 5;


------ Checking Data types ---------------------------------------

SELECT DATABASE();
SHOW DATABASES;

SELECT TABLE_NAME, COLUMN_NAME, DATA_TYPE
FROM information_schema.COLUMNS
WHERE TABLE_SCHEMA = 'sale_revenues';


---------------checking number of record in each table ----------------------

SELECT 'customers' AS Table_Name, COUNT(*) AS Total_Rows
FROM olist_customers_dataset

UNION ALL

SELECT 'geolocation', COUNT(*)
FROM olist_geolocation_dataset

UNION ALL

SELECT 'order_items', COUNT(*)
FROM olist_order_items_dataset

UNION ALL

SELECT 'order_payments', COUNT(*)
FROM olist_order_payments_dataset

UNION ALL

SELECT 'order_reviews', COUNT(*)
FROM olist_order_reviews_dataset

UNION ALL

SELECT 'orders', COUNT(*)
FROM olist_orders_dataset

UNION ALL

SELECT 'products', COUNT(*)
FROM olist_products_dataset

UNION ALL

SELECT 'sellers', COUNT(*)
FROM olist_sellers_dataset;


---------------------  checking missing values ---------------------------

SELECT * from olist_order_items_dataset
LIMIT 2;

SELECT COUNT(*) 
from olist_order_items_dataset;

DESCRIBE olist_order_items_dataset;
DESCRIBE olist_orders_dataset;

SELECT COUNT(*) as "null_values"
FROM olist_order_items_dataset
WHERE order_id IS NULL;


SELECT
    SUM(order_id IS NULL) AS order_id_null,
    SUM(order_item_id IS NULL) AS order_item_id_null,
    SUM(product_id IS NULL) AS product_id_null,
    SUM(seller_id IS NULL) AS seller_id_null,
    SUM(shipping_limit_date IS NULL) AS shipping_limit_date_null,
    SUM(price IS NULL) AS price_null,
    SUM(freight_value IS NULL) AS freight_value_null
FROM olist_order_items_dataset;


SELECT
    SUM(order_id IS NULL) AS order_id_null,
    SUM(customer_id IS NULL) AS customer_id_null,
    SUM(order_status IS NULL) AS order_status_null,
    SUM(order_purchase_timestamp IS NULL) AS order_purchase_timestamp_null,
    SUM(order_approved_at IS NULL) AS order_approved_at_null,
    SUM(order_delivered_carrier_date IS NULL) AS order_delivered_carrier_date_null,
    SUM(order_delivered_customer_date IS NULL) AS order_delivered_customer_date_null,
    SUM(order_estimated_delivery_date IS NULL) AS order_estimated_delivery_date_null
FROM olist_orders_dataset;

----similary we check with all table -----------


------------------------- checking order status distribution ---------------------------

DESCRIBE olist_orders_dataset;

SELECT * FROM olist_orders_dataset LIMIT 3;

SELECT order_status , COUNT(*) 
from olist_orders_dataset
GROUP By order_status;

-------------------------- validate delivery timestamp -------------------------------

SELECT COUNT(*) AS invalid_delivery_records
FROM olist_orders_dataset
WHERE order_delivered_customer_date < order_delivered_carrier_date
OR 
order_delivered_carrier_date < order_purchase_timestamp;


------------------------- checking duplicate primarys keys ------------------------

SELECT
    TABLE_NAME,
    COLUMN_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'sale_revenues'
AND CONSTRAINT_NAME = 'PRIMARY';