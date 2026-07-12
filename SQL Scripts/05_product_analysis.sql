-- ==========================================
-- PRODUCT ANALYSIS
-- ==========================================

USE ecommerce_analysis;

-- ==========================================
-- Q1. Total Products
-- ==========================================

SELECT COUNT(*) AS total_products
FROM products;

-- ==========================================
-- Q2. Top 10 Best Selling Products
-- ==========================================

SELECT
    product_id,
    COUNT(*) AS total_units_sold
FROM order_items
GROUP BY product_id
ORDER BY total_units_sold DESC
LIMIT 10;

-- ==========================================
-- Q3. Top 10 Highest Revenue Products
-- ==========================================

SELECT
    product_id,
    ROUND(SUM(price),2) AS total_revenue
FROM order_items
GROUP BY product_id
ORDER BY total_revenue DESC
LIMIT 10;

-- ==========================================
-- Q4. Average Product Price
-- ==========================================

SELECT
    ROUND(AVG(price),2) AS average_product_price
FROM order_items;

-- ==========================================
-- Q5. Top Product Categories
-- ==========================================

SELECT
    p.product_category_name,
    COUNT(oi.product_id) AS products_sold
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_category_name
ORDER BY products_sold DESC
LIMIT 10;

-- ==========================================
-- Q6. Category-wise Revenue
-- ==========================================

SELECT
    p.product_category_name,
    ROUND(SUM(oi.price),2) AS total_revenue
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_category_name
ORDER BY total_revenue DESC;

-- =====================================================
-- Q7. Total Revenue by Product Category
-- =====================================================

SELECT
    p.product_category_name,
    ROUND(SUM(oi.price),2) AS total_revenue
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_category_name
ORDER BY total_revenue DESC;

-- =====================================================
-- Q8. Average Product Price by Category
-- =====================================================

SELECT
    p.product_category_name,
    ROUND(AVG(oi.price),2) AS average_price
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_category_name
ORDER BY average_price DESC;

-- =====================================================
-- Q9. Top 10 Most Expensive Products Sold
-- =====================================================

SELECT
    product_id,
    MAX(price) AS highest_price
FROM order_items
GROUP BY product_id
ORDER BY highest_price DESC
LIMIT 10;

-- =====================================================
-- Q10. Cheapest Products Sold
-- =====================================================

SELECT
    product_id,
    MIN(price) AS lowest_price
FROM order_items
GROUP BY product_id
ORDER BY lowest_price
LIMIT 10;

-- =====================================================
-- Q11. Product Categories with Most Orders
-- =====================================================

SELECT
    p.product_category_name,
    COUNT(DISTINCT oi.order_id) AS total_orders
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_category_name
ORDER BY total_orders DESC;

-- =====================================================
-- Q12. Average Freight by Category
-- =====================================================

SELECT
    p.product_category_name,
    ROUND(AVG(oi.freight_value),2) AS avg_freight
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_category_name
ORDER BY avg_freight DESC;

-- =====================================================
-- Q13. Products Sold More Than 100 Times
-- =====================================================

SELECT
    product_id,
    COUNT(*) AS total_sales
FROM order_items
GROUP BY product_id
HAVING COUNT(*) > 100
ORDER BY total_sales DESC;

-- =====================================================
-- Q14. Product Revenue Contribution
-- =====================================================

SELECT
    product_id,
    ROUND(SUM(price),2) AS revenue
FROM order_items
GROUP BY product_id
ORDER BY revenue DESC
LIMIT 20;

-- =====================================================
-- Q15. Products with Highest Shipping Cost
-- =====================================================

SELECT
    product_id,
    ROUND(AVG(freight_value),2) AS avg_shipping
FROM order_items
GROUP BY product_id
ORDER BY avg_shipping DESC
LIMIT 10;