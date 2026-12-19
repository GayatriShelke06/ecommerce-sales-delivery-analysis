-- E-commerce Sales and Delivery Dashboard
-- Step 3: business questions (amounts are in Brazilian reais, R$)

USE olist;

-- 1. How many orders have no delivery date?
-- Result: 2,965
SELECT COUNT(*) AS orders_without_delivery_date
FROM orders
WHERE order_delivered_customer_date IS NULL;

-- 2. What are the statuses of those orders?
SELECT order_status, COUNT(*) AS total
FROM orders
WHERE order_delivered_customer_date IS NULL
GROUP BY order_status
ORDER BY total DESC;

-- 3. Total product sales
-- Result: 13,591,643.70
SELECT SUM(price) AS total_sales
FROM order_items;

-- 4. Total delivery charges
-- Result: 2,251,909.54
SELECT SUM(freight_value) AS total_freight
FROM order_items;

-- 5. Average order value
-- DISTINCT counts each order once, because an order can have several items
-- Result: 137.75
SELECT ROUND(SUM(price) / COUNT(DISTINCT order_id), 2) AS avg_order_value
FROM order_items;

-- 6. Which states do the most orders come from?
-- Result: SP 41,746 | RJ 12,852 | MG 11,635 | RS 5,466 | PR 5,045
-- SP has about 42% of all orders
SELECT customer_state, COUNT(*) AS total_orders
FROM customers
GROUP BY customer_state
ORDER BY total_orders DESC
LIMIT 5;

-- 7. Total product sales for each order status
-- Result: delivered 13,221,498.11 | shipped 150,727.44 | canceled 95,235.27
--         invoiced 61,526.37 | processing 60,439.22 | unavailable 2,007.69 | approved 209.60
SELECT o.order_status, SUM(oi.price) AS total_sales
FROM orders o
JOIN order_items oi
  ON o.order_id = oi.order_id
GROUP BY o.order_status
ORDER BY total_sales DESC;

-- 8. Product sales from canceled orders only
-- Result: 95,235.27
SELECT SUM(oi.price) AS canceled_sales
FROM orders o
JOIN order_items oi
  ON o.order_id = oi.order_id
WHERE o.order_status = 'canceled';

-- 9. How many orders arrived late? (first version, compares date and time)
-- Result: 7,827
SELECT COUNT(*) AS late_orders
FROM orders
WHERE order_delivered_customer_date > order_estimated_delivery_date;

-- 10. How many orders arrived late? (corrected)
-- The promised time is always midnight, so query 9 wrongly counts
-- orders that arrived on the promised day. DATE() compares days only.
-- Result: 6,535 (about 6.8% of the 96,476 orders with a delivery date)
SELECT COUNT(*) AS late_orders
FROM orders
WHERE DATE(order_delivered_customer_date) > DATE(order_estimated_delivery_date);

-- 11. How many reviews did each score get?
-- Result: 1 = 11,424 | 2 = 3,151 | 3 = 8,179 | 4 = 19,142 | 5 = 57,328
SELECT review_score, COUNT(*) AS total
FROM reviews
GROUP BY review_score
ORDER BY review_score;

-- 12. Do late orders get worse reviews?
-- Result: late = 2.27 | on time = 4.29 (out of 5)
-- Late orders score about 2 stars lower. This shows a link, not proof of cause.

-- Late orders
SELECT AVG(r.review_score) AS avg_score
FROM orders o
JOIN reviews r
  ON o.order_id = r.order_id
WHERE DATE(o.order_delivered_customer_date) > DATE(o.order_estimated_delivery_date);

-- On-time orders
SELECT AVG(r.review_score) AS avg_score
FROM orders o
JOIN reviews r
  ON o.order_id = r.order_id
WHERE DATE(o.order_delivered_customer_date) <= DATE(o.order_estimated_delivery_date);
