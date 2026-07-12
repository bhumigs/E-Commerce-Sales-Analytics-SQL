-- ==========================================
-- BUSINESS CASE STUDIES
-- ==========================================

USE ecommerce_analysis;

-- =====================================================
-- Case Study 1
-- Top 10 VIP Customers by Total Spending
-- =====================================================

SELECT
    o.customer_id,
    ROUND(SUM(oi.price),2) AS total_spent
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id
GROUP BY o.customer_id
ORDER BY total_spent DESC
LIMIT 10;

-- =====================================================
-- Case Study 2
-- Top 10 Sellers Eligible for Performance Bonus
-- =====================================================

SELECT
    seller_id,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(price),2) AS total_revenue
FROM order_items
GROUP BY seller_id
ORDER BY total_revenue DESC
LIMIT 10;

-- =====================================================
-- Case Study 3
-- Top 10 Cities by Revenue
-- =====================================================

SELECT
    c.customer_city,
    ROUND(SUM(oi.price),2) AS revenue
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
GROUP BY c.customer_city
ORDER BY revenue DESC
LIMIT 10;

-- =====================================================
-- Case Study 4
-- Best Performing Product Categories
-- =====================================================

SELECT
    p.product_category_name,
    ROUND(SUM(oi.price),2) AS revenue
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_category_name
ORDER BY revenue DESC
LIMIT 10;

-- =====================================================
-- Case Study 5
-- Average Delivery Time by Order Status
-- =====================================================

SELECT
    order_status,
    ROUND(
        AVG(DATEDIFF(order_delivered_customer_date,
                     order_purchase_timestamp)),2
    ) AS avg_delivery_days
FROM orders
GROUP BY order_status;

-- =====================================================
-- Case Study 6
-- Customers with Above Average Spending
-- =====================================================

SELECT
    customer_id,
    total_spent
FROM
(
    SELECT
        o.customer_id,
        SUM(oi.price) AS total_spent
    FROM orders o
    JOIN order_items oi
    ON o.order_id = oi.order_id
    GROUP BY o.customer_id
) t
WHERE total_spent >
(
    SELECT AVG(total_customer_spending)
    FROM
    (
        SELECT
            SUM(oi.price) AS total_customer_spending
        FROM orders o
        JOIN order_items oi
        ON o.order_id = oi.order_id
        GROUP BY o.customer_id
    ) avg_table
)
ORDER BY total_spent DESC;

-- =====================================================
-- Case Study 7
-- Top 10 Products by Revenue
-- =====================================================

SELECT
    product_id,
    ROUND(SUM(price),2) AS revenue
FROM order_items
GROUP BY product_id
ORDER BY revenue DESC
LIMIT 10;

-- =====================================================
-- Case Study 8
-- States Generating Highest Revenue
-- =====================================================

SELECT
    c.customer_state,
    ROUND(SUM(oi.price),2) AS revenue
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
GROUP BY c.customer_state
ORDER BY revenue DESC;

-- =====================================================
-- Case Study 9
-- Payment Method Contribution
-- =====================================================

SELECT
    payment_type,
    ROUND(SUM(payment_value),2) AS total_payment
FROM order_payments
GROUP BY payment_type
ORDER BY total_payment DESC;

-- =====================================================
-- Case Study 10
-- Seller Ranking by Revenue
-- =====================================================

SELECT
    seller_id,
    SUM(price) AS revenue,
    RANK() OVER(ORDER BY SUM(price) DESC) AS seller_rank
FROM order_items
GROUP BY seller_id;