-- ==========================================
-- SELLER ANALYSIS
-- ==========================================

USE ecommerce_analysis;

-- =====================================================
-- Q1. Total Number of Sellers
-- =====================================================

SELECT COUNT(*) AS total_sellers
FROM sellers;

-- =====================================================
-- Q2. Top 10 Sellers by Revenue
-- =====================================================

SELECT
    seller_id,
    ROUND(SUM(price),2) AS total_revenue
FROM order_items
GROUP BY seller_id
ORDER BY total_revenue DESC
LIMIT 10;

-- =====================================================
-- Q3. Top 10 Sellers by Orders
-- =====================================================

SELECT
    seller_id,
    COUNT(DISTINCT order_id) AS total_orders
FROM order_items
GROUP BY seller_id
ORDER BY total_orders DESC
LIMIT 10;

-- =====================================================
-- Q4. Average Revenue Per Seller
-- =====================================================

SELECT
    seller_id,
    ROUND(AVG(price),2) AS average_revenue
FROM order_items
GROUP BY seller_id
ORDER BY average_revenue DESC
LIMIT 10;

-- =====================================================
-- Q5. Average Shipping Cost Per Seller
-- =====================================================

SELECT
    seller_id,
    ROUND(AVG(freight_value),2) AS average_shipping_cost
FROM order_items
GROUP BY seller_id
ORDER BY average_shipping_cost DESC
LIMIT 10;

-- =====================================================
-- Q6. Total Freight Charges by Seller
-- =====================================================

SELECT
    seller_id,
    ROUND(SUM(freight_value),2) AS total_freight
FROM order_items
GROUP BY seller_id
ORDER BY total_freight DESC
LIMIT 10;

-- =====================================================
-- Q7. Sellers with Highest Average Product Price
-- =====================================================

SELECT
    seller_id,
    ROUND(AVG(price),2) AS average_product_price
FROM order_items
GROUP BY seller_id
ORDER BY average_product_price DESC
LIMIT 10;

-- =====================================================
-- Q8. Sellers Selling the Most Products
-- =====================================================

SELECT
    seller_id,
    COUNT(product_id) AS total_products_sold
FROM order_items
GROUP BY seller_id
ORDER BY total_products_sold DESC
LIMIT 10;

-- =====================================================
-- Q9. Sellers with Revenue Above Overall Average
-- =====================================================

SELECT
    seller_id,
    ROUND(SUM(price),2) AS revenue
FROM order_items
GROUP BY seller_id
HAVING SUM(price) >
(
    SELECT AVG(total_revenue)
    FROM
    (
        SELECT SUM(price) AS total_revenue
        FROM order_items
        GROUP BY seller_id
    ) t
)
ORDER BY revenue DESC;

-- =====================================================
-- Q10. Revenue Contribution of Top 10 Sellers
-- =====================================================

SELECT
    seller_id,
    ROUND(SUM(price),2) AS revenue
FROM order_items
GROUP BY seller_id
ORDER BY revenue DESC
LIMIT 10;

-- =====================================================
-- Q11. Number of Unique Products Sold by Each Seller
-- =====================================================

SELECT
    seller_id,
    COUNT(DISTINCT product_id) AS unique_products
FROM order_items
GROUP BY seller_id
ORDER BY unique_products DESC
LIMIT 10;

-- =====================================================
-- Q12. Seller Performance Ranking
-- =====================================================

SELECT
    seller_id,
    ROUND(SUM(price),2) AS revenue,
    RANK() OVER(ORDER BY SUM(price) DESC) AS seller_rank
FROM order_items
GROUP BY seller_id;