-- ==========================================
-- PAYMENT ANALYSIS
-- ==========================================

USE ecommerce_analysis;

-- =====================================================
-- Q1. Total Payments
-- =====================================================

SELECT COUNT(*) AS total_payments
FROM order_payments;

-- =====================================================
-- Q2. Total Payment Value
-- =====================================================

SELECT ROUND(SUM(payment_value),2) AS total_payment_value
FROM order_payments;

-- =====================================================
-- Q3. Average Payment Value
-- =====================================================

SELECT ROUND(AVG(payment_value),2) AS average_payment
FROM order_payments;

-- =====================================================
-- Q4. Payment Method Distribution
-- =====================================================

SELECT
    payment_type,
    COUNT(*) AS total_transactions
FROM order_payments
GROUP BY payment_type
ORDER BY total_transactions DESC;

-- =====================================================
-- Q5. Revenue by Payment Method
-- =====================================================

SELECT
    payment_type,
    ROUND(SUM(payment_value),2) AS total_revenue
FROM order_payments
GROUP BY payment_type
ORDER BY total_revenue DESC;

-- =====================================================
-- Q6. Average Installments by Payment Type
-- =====================================================

SELECT
    payment_type,
    ROUND(AVG(payment_installments),2) AS avg_installments
FROM order_payments
GROUP BY payment_type
ORDER BY avg_installments DESC;

-- =====================================================
-- Q7. Maximum Payment Value
-- =====================================================

SELECT
    order_id,
    payment_type,
    payment_value
FROM order_payments
ORDER BY payment_value DESC
LIMIT 10;

-- =====================================================
-- Q8. Minimum Payment Value
-- =====================================================

SELECT
    order_id,
    payment_type,
    payment_value
FROM order_payments
ORDER BY payment_value
LIMIT 10;

-- =====================================================
-- Q9. Orders Paid in More Than 1 Installment
-- =====================================================

SELECT COUNT(*) AS installment_orders
FROM order_payments
WHERE payment_installments > 1;

-- =====================================================
-- Q10. Highest Installment Payments
-- =====================================================

SELECT
    order_id,
    payment_installments,
    payment_value
FROM order_payments
ORDER BY payment_installments DESC, payment_value DESC
LIMIT 10;

-- =====================================================
-- Q11. Payment Value Above Average
-- =====================================================

SELECT
    order_id,
    payment_type,
    payment_value
FROM order_payments
WHERE payment_value >
(
    SELECT AVG(payment_value)
    FROM order_payments
);

-- =====================================================
-- Q12. Percentage of Transactions by Payment Method
-- =====================================================

SELECT
    payment_type,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM order_payments),
        2
    ) AS percentage
FROM order_payments
GROUP BY payment_type
ORDER BY percentage DESC;