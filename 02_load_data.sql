-- E-commerce Sales and Delivery Dashboard
-- Step 2: load the CSV files (run once)
-- Change the folder if yours is different: SHOW VARIABLES LIKE 'secure_file_priv';

USE olist;

-- Customers: expected 99,441 rows
LOAD DATA INFILE 'D:/MySQL/Data/Uploads/olist_customers_dataset.csv'
INTO TABLE customers
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Orders: expected 99,441 rows
-- NULLIF turns blank dates into NULL
LOAD DATA INFILE 'D:/MySQL/Data/Uploads/olist_orders_dataset.csv'
INTO TABLE orders
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(order_id, customer_id, order_status, order_purchase_timestamp,
 @approved, @carrier, @delivered, order_estimated_delivery_date)
SET
  order_approved_at = NULLIF(@approved, ''),
  order_delivered_carrier_date = NULLIF(@carrier, ''),
  order_delivered_customer_date = NULLIF(@delivered, '');

-- Order items: expected 112,650 rows
LOAD DATA INFILE 'D:/MySQL/Data/Uploads/olist_order_items_dataset.csv'
INTO TABLE order_items
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Reviews: expected 99,224 rows
-- Comments contain commas, line breaks and Portuguese letters
LOAD DATA INFILE 'D:/MySQL/Data/Uploads/olist_order_reviews_dataset.csv'
INTO TABLE reviews
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' ENCLOSED BY '"' ESCAPED BY ''
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(review_id, order_id, review_score, review_comment_title,
 review_comment_message, review_creation_date, @answered)
SET review_answer_timestamp = TRIM(TRAILING '\r' FROM @answered);

-- Check the row counts
SELECT COUNT(*) FROM customers;
SELECT COUNT(*) FROM orders;
SELECT COUNT(*) FROM order_items;
SELECT COUNT(*) FROM reviews;
