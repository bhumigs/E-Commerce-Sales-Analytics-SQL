-- ==========================================
-- REVIEW ANALYSIS
-- ==========================================

USE ecommerce_analysis;

-- =====================================================
-- Q1. Total Reviews
-- =====================================================

SELECT COUNT(*) AS total_reviews
FROM order_reviews;

-- =====================================================
-- Q2. Average Review Score
-- =====================================================

SELECT
ROUND(AVG(review_score),2) AS average_review_score
FROM order_reviews;

-- =====================================================
-- Q3. Review Score Distribution
-- =====================================================

SELECT
review_score,
COUNT(*) AS total_reviews
FROM order_reviews
GROUP BY review_score
ORDER BY review_score DESC;

-- =====================================================
-- Q4. Top 10 Highest Rated Sellers
-- =====================================================

SELECT
oi.seller_id,
ROUND(AVG(r.review_score),2) AS average_rating,
COUNT(*) AS total_reviews
FROM order_reviews r
JOIN order_items oi
ON r.order_id = oi.order_id
GROUP BY oi.seller_id
HAVING COUNT(*) >= 10
ORDER BY average_rating DESC, total_reviews DESC
LIMIT 10;

-- =====================================================
-- Q5. Top 10 Lowest Rated Sellers
-- =====================================================

SELECT
oi.seller_id,
ROUND(AVG(r.review_score),2) AS average_rating,
COUNT(*) AS total_reviews
FROM order_reviews r
JOIN order_items oi
ON r.order_id = oi.order_id
GROUP BY oi.seller_id
HAVING COUNT(*) >= 10
ORDER BY average_rating ASC, total_reviews DESC
LIMIT 10;

-- =====================================================
-- Q6. Average Review Score by Product Category
-- =====================================================

SELECT
p.product_category_name,
ROUND(AVG(r.review_score),2) AS average_rating
FROM order_reviews r
JOIN order_items oi
ON r.order_id = oi.order_id
JOIN products p
ON oi.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY average_rating DESC;

-- =====================================================
-- Q7. Categories with Most Reviews
-- =====================================================

SELECT
p.product_category_name,
COUNT(*) AS total_reviews
FROM order_reviews r
JOIN order_items oi
ON r.order_id = oi.order_id
JOIN products p
ON oi.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY total_reviews DESC
LIMIT 10;

-- =====================================================
-- Q8. Orders with Perfect Rating
-- =====================================================

SELECT
COUNT(*) AS five_star_orders
FROM order_reviews
WHERE review_score = 5;

-- =====================================================
-- Q9. Orders with Poor Rating
-- =====================================================

SELECT
COUNT(*) AS low_rated_orders
FROM order_reviews
WHERE review_score <= 2;

-- =====================================================
-- Q10. Percentage of 5-Star Reviews
-- =====================================================

SELECT
ROUND(
100 * SUM(CASE WHEN review_score = 5 THEN 1 ELSE 0 END)
/ COUNT(*),2
) AS five_star_percentage
FROM order_reviews;

-- =====================================================
-- Q11. Highest Reviewed Product Categories
-- =====================================================

SELECT
p.product_category_name,
COUNT(DISTINCT r.review_id) AS reviews
FROM order_reviews r
JOIN order_items oi
ON r.order_id = oi.order_id
JOIN products p
ON oi.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY reviews DESC
LIMIT 10;

-- =====================================================
-- Q12. Review Score by Order Status
-- =====================================================

SELECT
o.order_status,
ROUND(AVG(r.review_score),2) AS average_rating
FROM orders o
JOIN order_reviews r
ON o.order_id = r.order_id
GROUP BY o.order_status;