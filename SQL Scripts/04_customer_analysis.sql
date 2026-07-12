-- ==========================================
-- CUSTOMER ANALYSIS
-- ==========================================

USE ecommerce_analysis;

-- ==========================================
-- Q1. Total Customers
-- ==========================================

SELECT COUNT(DISTINCT customer_id) AS total_customers
FROM customers;

-- ==========================================
-- Q2. Customers by State
-- ==========================================

SELECT
    customer_state,
    COUNT(*) AS total_customers
FROM customers
GROUP BY customer_state
ORDER BY total_customers DESC;

-- ==========================================
-- Q3. Top 10 Cities by Number of Customers
-- ==========================================

SELECT
    customer_city,
    COUNT(*) AS total_customers
FROM customers
GROUP BY customer_city
ORDER BY total_customers DESC
LIMIT 10;

-- ==========================================
-- Q4. Number of Orders Placed by Each Customer
-- ==========================================

SELECT
    customer_id,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY customer_id
ORDER BY total_orders DESC
LIMIT 10;

-- ==========================================
-- Q5. Number of Customers for Each Order Status
-- ==========================================

SELECT
    o.order_status,
    COUNT(DISTINCT c.customer_id) AS total_customers
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY o.order_status
ORDER BY total_customers DESC;
-- =====================================================
-- Q6. Top 10 Customers by Number of Orders
-- =====================================================

SELECT
    customer_id,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY customer_id
ORDER BY total_orders DESC
LIMIT 10;

-- =====================================================
-- Q7. Customers from Each City
-- =====================================================

SELECT
    customer_city,
    COUNT(*) AS total_customers
FROM customers
GROUP BY customer_city
ORDER BY total_customers DESC;

-- =====================================================
-- Q8. Customers from Each State
-- =====================================================

SELECT
    customer_state,
    COUNT(*) AS total_customers
FROM customers
GROUP BY customer_state
ORDER BY total_customers DESC;

-- =====================================================
-- Q9. Top 10 Customers by Total Spending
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
-- Q10. Average Spending Per Customer
-- =====================================================

SELECT
    ROUND(AVG(customer_total),2) AS avg_customer_spending
FROM
(
    SELECT
        o.customer_id,
        SUM(oi.price) AS customer_total
    FROM orders o
    JOIN order_items oi
    ON o.order_id = oi.order_id
    GROUP BY o.customer_id
) t;

-- =====================================================
-- Q11. Customers with More Than 5 Orders
-- =====================================================

SELECT
    customer_id,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY customer_id
HAVING COUNT(order_id) > 5
ORDER BY total_orders DESC;

-- =====================================================
-- Q12. Customers with Only One Order
-- =====================================================

SELECT
    customer_id,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY customer_id
HAVING COUNT(order_id) = 1;

-- =====================================================
-- Q13. Top 10 Cities by Revenue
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
-- Q14. Top 10 States by Revenue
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
ORDER BY revenue DESC
LIMIT 10;

-- =====================================================
-- Q15. Customer Distribution by State
-- =====================================================

SELECT
    customer_state,
    ROUND(100 * COUNT(*) /
    (SELECT COUNT(*) FROM customers),2) AS percentage
FROM customers
GROUP BY customer_state
ORDER BY percentage DESC;