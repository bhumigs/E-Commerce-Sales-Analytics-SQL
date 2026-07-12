-- ==========================================
-- ADVANCED SQL
-- ==========================================

USE ecommerce_analysis;

-- =====================================================
-- Q1. Top 10 Customers by Spending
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
-- Q2. Rank Sellers by Revenue
-- =====================================================

SELECT
    seller_id,
    SUM(price) AS revenue,
    RANK() OVER (ORDER BY SUM(price) DESC) AS seller_rank
FROM order_items
GROUP BY seller_id;

-- =====================================================
-- Q3. Dense Rank Products by Revenue
-- =====================================================

SELECT
    product_id,
    SUM(price) AS revenue,
    DENSE_RANK() OVER (ORDER BY SUM(price) DESC) AS product_rank
FROM order_items
GROUP BY product_id;

-- =====================================================
-- Q4. Row Number for Orders
-- =====================================================

SELECT
    order_id,
    price,
    ROW_NUMBER() OVER (ORDER BY price DESC) AS row_num
FROM order_items;

-- =====================================================
-- Q5. Running Revenue
-- =====================================================

SELECT
    order_id,
    price,
    SUM(price) OVER (ORDER BY order_id) AS running_total
FROM order_items;

-- =====================================================
-- Q6. Revenue Above Average
-- =====================================================

SELECT
    order_id,
    product_id,
    price
FROM order_items
WHERE price >
(
    SELECT AVG(price)
    FROM order_items
);

-- =====================================================
-- Q7. Seller Revenue using CTE
-- =====================================================

WITH seller_revenue AS
(
    SELECT
        seller_id,
        SUM(price) AS total_revenue
    FROM order_items
    GROUP BY seller_id
)

SELECT *
FROM seller_revenue
ORDER BY total_revenue DESC;

-- =====================================================
-- Q8. Top Product in Each Seller
-- =====================================================

WITH ranked_products AS
(
    SELECT
        seller_id,
        product_id,
        SUM(price) AS revenue,
        ROW_NUMBER() OVER
        (
            PARTITION BY seller_id
            ORDER BY SUM(price) DESC
        ) AS rn
    FROM order_items
    GROUP BY seller_id, product_id
)

SELECT
    seller_id,
    product_id,
    revenue
FROM ranked_products
WHERE rn = 1;

-- =====================================================
-- Q9. Revenue Difference from Previous Seller
-- =====================================================

SELECT
    seller_id,
    SUM(price) AS revenue,
    LAG(SUM(price))
    OVER (ORDER BY SUM(price) DESC) AS previous_revenue
FROM order_items
GROUP BY seller_id;

-- =====================================================
-- Q10. Revenue Quartiles
-- =====================================================

SELECT
    seller_id,
    SUM(price) AS revenue,
    NTILE(4) OVER (ORDER BY SUM(price) DESC) AS revenue_quartile
FROM order_items
GROUP BY seller_id;