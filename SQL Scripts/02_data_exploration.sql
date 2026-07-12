-- ==========================================
-- DATA EXPLORATION
-- ==========================================

USE ecommerce_analysis;

-- Show all tables
SHOW TABLES;

-- Explore Customers
SELECT * FROM customers LIMIT 10;
DESCRIBE customers;

-- Explore Orders
SELECT * FROM orders LIMIT 10;
DESCRIBE orders;

-- Explore Order Items
SELECT * FROM order_items LIMIT 10;
DESCRIBE order_items;

-- Explore Products
SELECT * FROM products LIMIT 10;
DESCRIBE products;

-- Explore Sellers
SELECT * FROM sellers LIMIT 10;
DESCRIBE sellers;

-- Explore Order Payments
SELECT * FROM order_payments LIMIT 10;
DESCRIBE order_payments;

-- Explore Order Reviews
SELECT * FROM order_reviews LIMIT 10;
DESCRIBE order_reviews;

-- Explore Geolocation
SELECT * FROM geolocation LIMIT 10;
DESCRIBE geolocation;

-- Explore Product Category Translation
SELECT * FROM product_category_name_translation LIMIT 10;
DESCRIBE product_category_name_translation;