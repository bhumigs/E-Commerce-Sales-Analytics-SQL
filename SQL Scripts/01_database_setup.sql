-- ==========================================
-- E-Commerce Sales Analytics Project
-- Database Setup & Verification
-- ==========================================

USE ecommerce_analysis;

-- Show all tables
SHOW TABLES;

-- Verify row count in each table

SELECT COUNT(*) AS customers FROM customers;

SELECT COUNT(*) AS orders FROM orders;

SELECT COUNT(*) AS order_items FROM order_items;

SELECT COUNT(*) AS order_payments FROM order_payments;

SELECT COUNT(*) AS order_reviews FROM order_reviews;

SELECT COUNT(*) AS products FROM products;

SELECT COUNT(*) AS sellers FROM sellers;

SELECT COUNT(*) AS geolocation FROM geolocation;

SELECT COUNT(*) AS category_translation
FROM product_category_name_translation;