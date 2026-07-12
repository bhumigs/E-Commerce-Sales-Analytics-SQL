-- ==========================================
-- SALES ANALYSIS
-- ==========================================

USE ecommerce_analysis;

-- =====================================================
-- Q1. Total Number of Orders
-- =====================================================

SELECT COUNT(*) AS total_orders
FROM orders;

-- =====================================================
-- Q2. Total Revenue Generated
-- =====================================================

SELECT ROUND(SUM(price),2) AS total_revenue
FROM order_items;

-- =====================================================
-- Q3. Average Order Value
-- =====================================================

SELECT ROUND(SUM(price)/COUNT(DISTINCT order_id),2) AS average_order_value
FROM order_items;

-- =====================================================
-- Q4. Average Shipping Cost Per Order
-- =====================================================

SELECT ROUND(AVG(freight_value),2) AS average_shipping_cost
FROM order_items;

-- =====================================================
-- Q5. Highest Order Value
-- =====================================================

SELECT
    order_id,
    ROUND(SUM(price),2) AS order_value
FROM order_items
GROUP BY order_id
ORDER BY order_value DESC
LIMIT 10;

-- =====================================================
-- Q6. Lowest Order Value
-- =====================================================

SELECT
    order_id,
    ROUND(SUM(price),2) AS order_value
FROM order_items
GROUP BY order_id
ORDER BY order_value
LIMIT 10;
-- =====================================================
-- Q7. Monthly Revenue Trend
-- =====================================================

SELECT
    DATE_FORMAT(o.order_purchase_timestamp,'%Y-%m') AS month,
    ROUND(SUM(oi.price),2) AS revenue
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id
GROUP BY month
ORDER BY month;

-- =====================================================
-- Q8. Monthly Order Count
-- =====================================================

SELECT
    DATE_FORMAT(order_purchase_timestamp,'%Y-%m') AS month,
    COUNT(*) AS total_orders
FROM orders
GROUP BY month
ORDER BY month;

-- =====================================================
-- Q9. Revenue by Order Status
-- =====================================================

SELECT
    o.order_status,
    ROUND(SUM(oi.price),2) AS revenue
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id
GROUP BY o.order_status
ORDER BY revenue DESC;

-- =====================================================
-- Q10. Average Products Per Order
-- =====================================================

SELECT
    ROUND(AVG(product_count),2) AS avg_products_per_order
FROM
(
    SELECT
        order_id,
        COUNT(*) AS product_count
    FROM order_items
    GROUP BY order_id
) t;

-- =====================================================
-- Q11. Top 10 Most Expensive Order Items
-- =====================================================

SELECT
    order_id,
    product_id,
    price
FROM order_items
ORDER BY price DESC
LIMIT 10;

-- =====================================================
-- Q12. Top 10 Orders by Number of Products
-- =====================================================

SELECT
    order_id,
    COUNT(*) AS total_products
FROM order_items
GROUP BY order_id
ORDER BY total_products DESC
LIMIT 10;

-- =====================================================
-- Q13. Total Freight Charges
-- =====================================================

SELECT
    ROUND(SUM(freight_value),2) AS total_freight
FROM order_items;

-- =====================================================
-- Q14. Percentage of Delivered Orders
-- =====================================================

SELECT
    ROUND(
        100 * SUM(CASE WHEN order_status='delivered' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS delivered_percentage
FROM orders;

-- =====================================================
-- Q15. Top 10 Highest Freight Cost Orders
-- =====================================================

SELECT
    order_id,
    ROUND(SUM(freight_value),2) AS freight_cost
FROM order_items
GROUP BY order_id
ORDER BY freight_cost DESC
LIMIT 10;