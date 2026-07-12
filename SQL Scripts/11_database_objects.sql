-- ==========================================
-- DATABASE OBJECTS
-- Views | Indexes | Stored Procedure
-- ==========================================

USE ecommerce_analysis;

-- =====================================================
-- VIEW 1 : Monthly Sales
-- =====================================================

CREATE OR REPLACE VIEW vw_monthly_sales AS
SELECT
    DATE_FORMAT(o.order_purchase_timestamp,'%Y-%m') AS month,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.price),2) AS total_revenue
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id
GROUP BY month;

-- Check View
SELECT * FROM vw_monthly_sales;

-- =====================================================
-- VIEW 2 : Seller Revenue
-- =====================================================

CREATE OR REPLACE VIEW vw_seller_revenue AS
SELECT
    seller_id,
    ROUND(SUM(price),2) AS total_revenue
FROM order_items
GROUP BY seller_id;

-- Check View
SELECT *
FROM vw_seller_revenue
ORDER BY total_revenue DESC;

-- =====================================================
-- INDEXES
-- (TEXT columns require a prefix length)
-- =====================================================

CREATE INDEX idx_orders_customer
ON orders(customer_id(32));

CREATE INDEX idx_order_items_product
ON order_items(product_id(32));

CREATE INDEX idx_order_items_seller
ON order_items(seller_id(32));

-- =====================================================
-- STORED PROCEDURE
-- =====================================================

DROP PROCEDURE IF EXISTS GetTopSellers;

DELIMITER $$

CREATE PROCEDURE GetTopSellers(IN top_n INT)
BEGIN
    SELECT
        seller_id,
        ROUND(SUM(price),2) AS total_revenue
    FROM order_items
    GROUP BY seller_id
    ORDER BY total_revenue DESC
    LIMIT top_n;
END $$

DELIMITER ;

-- Execute Procedure
CALL GetTopSellers(10);

-- =====================================================
-- QUERY EXECUTION PLAN
-- =====================================================

EXPLAIN
SELECT
    seller_id,
    SUM(price) AS total_revenue
FROM order_items
GROUP BY seller_id;