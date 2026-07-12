-- ==========================================
-- DELIVERY ANALYSIS
-- ==========================================

USE ecommerce_analysis;

-- =====================================================
-- Q1. Total Delivered Orders
-- =====================================================

SELECT COUNT(*) AS delivered_orders
FROM orders
WHERE order_status = 'delivered';

-- =====================================================
-- Q2. Average Delivery Time (Days)
-- =====================================================

SELECT
ROUND(
AVG(DATEDIFF(order_delivered_customer_date,
             order_purchase_timestamp)),2
) AS avg_delivery_days
FROM orders
WHERE order_status='delivered';

-- =====================================================
-- Q3. Top 10 Longest Delivery Times
-- =====================================================

SELECT
order_id,
DATEDIFF(order_delivered_customer_date,
         order_purchase_timestamp) AS delivery_days
FROM orders
WHERE order_status='delivered'
ORDER BY delivery_days DESC
LIMIT 10;

-- =====================================================
-- Q4. Top 10 Fastest Deliveries
-- =====================================================

SELECT
order_id,
DATEDIFF(order_delivered_customer_date,
         order_purchase_timestamp) AS delivery_days
FROM orders
WHERE order_status='delivered'
ORDER BY delivery_days
LIMIT 10;

-- =====================================================
-- Q5. Orders Delivered After Estimated Date
-- =====================================================

SELECT COUNT(*) AS late_deliveries
FROM orders
WHERE order_delivered_customer_date >
order_estimated_delivery_date;

-- =====================================================
-- Q6. Orders Delivered Before Estimated Date
-- =====================================================

SELECT COUNT(*) AS early_deliveries
FROM orders
WHERE order_delivered_customer_date <
order_estimated_delivery_date;

-- =====================================================
-- Q7. Average Delivery Time by Order Status
-- =====================================================

SELECT
order_status,
ROUND(
AVG(DATEDIFF(order_delivered_customer_date,
             order_purchase_timestamp)),2
) AS avg_days
FROM orders
GROUP BY order_status;

-- =====================================================
-- Q8. Monthly Delivery Count
-- =====================================================

SELECT
DATE_FORMAT(order_purchase_timestamp,'%Y-%m') AS month,
COUNT(*) AS delivered_orders
FROM orders
WHERE order_status='delivered'
GROUP BY month
ORDER BY month;

-- =====================================================
-- Q9. Percentage of Delivered Orders
-- =====================================================

SELECT
ROUND(
100 * SUM(CASE WHEN order_status='delivered' THEN 1 ELSE 0 END)
/ COUNT(*),2
) AS delivery_percentage
FROM orders;

-- =====================================================
-- Q10. Average Delay Beyond Estimated Delivery
-- =====================================================

SELECT
ROUND(
AVG(
DATEDIFF(order_delivered_customer_date,
         order_estimated_delivery_date)
),2
) AS average_delay_days
FROM orders
WHERE order_delivered_customer_date >
order_estimated_delivery_date;

-- =====================================================
-- Q11. Top 10 Most Recent Deliveries
-- =====================================================

SELECT
order_id,
order_delivered_customer_date
FROM orders
WHERE order_status='delivered'
ORDER BY order_delivered_customer_date DESC
LIMIT 10;

-- =====================================================
-- Q12. Orders Not Yet Delivered
-- =====================================================

SELECT COUNT(*) AS pending_orders
FROM orders
WHERE order_status <> 'delivered';