# 🛒 E-Commerce Sales Analytics using MySQL

## 📌 Project Overview

This project analyzes a real-world Brazilian E-Commerce dataset (Olist) using **MySQL**. The objective is to extract meaningful business insights from customer orders, payments, products, sellers, deliveries, and reviews using SQL.

The project is organized into multiple SQL modules, covering everything from basic data exploration to advanced SQL concepts such as Common Table Expressions (CTEs), Window Functions, Views, Stored Procedures, and Query Optimization.

---

## 📊 Dataset

- **Dataset:** Olist Brazilian E-Commerce Public Dataset
- **Source:** Kaggle
- **Database:** MySQL 8.0
- **Records:** 100K+ Orders
- **Tables:** 9

### Tables Used

- customers
- orders
- order_items
- order_payments
- order_reviews
- products
- sellers
- geolocation
- product_category_name_translation

---

# 🛠 Tech Stack

- MySQL 8.0
- SQL
- Python
- Pandas
- SQLAlchemy
- PyMySQL
- VS Code
- Git
- GitHub

---

# 📂 Project Structure

```
E-Commerce-Sales-Analytics-SQL/
│
├── SQL_Scripts/
│   ├── 01_database_setup.sql
│   ├── 02_data_exploration.sql
│   ├── 03_sales_analysis.sql
│   ├── 04_customer_analysis.sql
│   ├── 05_product_analysis.sql
│   ├── 06_seller_analysis.sql
│   ├── 07_delivery_analysis.sql
│   ├── 08_payment_analysis.sql
│   ├── 09_review_analysis.sql
│   ├── 10_advanced_sql.sql
│   ├── 11_database_objects.sql
│   └── 12_business_case_studies.sql
│
├── README.md
└── .gitignore
```

---

# 📈 SQL Concepts Used

- SELECT
- WHERE
- ORDER BY
- GROUP BY
- HAVING
- INNER JOIN
- Aggregate Functions
- CASE Statements
- Subqueries
- Correlated Subqueries
- Common Table Expressions (CTEs)
- Window Functions
  - ROW_NUMBER()
  - RANK()
  - DENSE_RANK()
  - LAG()
  - NTILE()
- Views
- Stored Procedures
- Indexes
- EXPLAIN

---

# 📊 Analysis Modules

### 1. Database Setup
- Database verification
- Table validation
- Row count verification

### 2. Data Exploration
- Data inspection
- Schema exploration
- Table structure analysis

### 3. Sales Analysis
- Revenue analysis
- Monthly sales trends
- Average order value
- Freight analysis
- Order status analysis

### 4. Customer Analysis
- Customer distribution
- High-value customers
- Customer spending
- City and state analysis

### 5. Product Analysis
- Best-selling products
- Category performance
- Product revenue
- Freight cost analysis

### 6. Seller Analysis
- Seller revenue
- Seller ranking
- Order performance
- Shipping analysis

### 7. Delivery Analysis
- Delivery time analysis
- Late deliveries
- Early deliveries
- Delivery performance

### 8. Payment Analysis
- Payment methods
- Installment analysis
- Payment value distribution

### 9. Review Analysis
- Review score distribution
- Seller ratings
- Product category ratings

### 10. Advanced SQL
- CTEs
- Window Functions
- Ranking
- Running Totals
- Analytical SQL

### 11. Database Objects
- Views
- Stored Procedures
- Indexes
- Query Execution Plan

### 12. Business Case Studies
- VIP Customers
- Top Sellers
- Revenue Analysis
- Product Performance
- Payment Insights

---

# 📌 Business Questions Solved

- Which states generate the highest revenue?
- Which product categories contribute the most revenue?
- Who are the top-performing sellers?
- Which customers spend the most?
- How has monthly revenue changed over time?
- Which payment methods are most commonly used?
- How efficient are deliveries?
- Which product categories receive the highest ratings?
- Which sellers generate above-average revenue?
- Which customers qualify as VIP customers?

---

# 🚀 Key Features

- 12 Modular SQL Scripts
- 60+ SQL Queries
- Advanced SQL Techniques
- Business-Oriented Analysis
- Query Optimization
- Reusable Database Views
- Stored Procedures
- Performance Analysis

---

# 📥 Import Process

The dataset was imported into MySQL using **Python**, **Pandas**, **SQLAlchemy**, and **PyMySQL**.

Steps:
1. Read CSV files using Pandas.
2. Connect Python to MySQL using SQLAlchemy.
3. Load tables using `pandas.to_sql()`.
4. Verify imported data using SQL queries.

---

# ▶️ How to Run

1. Clone the repository

```
git clone https://github.com/yourusername/E-Commerce-Sales-Analytics-SQL.git
```

2. Create a MySQL database.

3. Import the Olist dataset into MySQL.

4. Execute the SQL scripts in order:

```
01_database_setup.sql
02_data_exploration.sql
03_sales_analysis.sql
04_customer_analysis.sql
05_product_analysis.sql
06_seller_analysis.sql
07_delivery_analysis.sql
08_payment_analysis.sql
09_review_analysis.sql
10_advanced_sql.sql
11_database_objects.sql
12_business_case_studies.sql
```

---

# 📚 Learning Outcomes

Through this project, I strengthened my understanding of:

- SQL Query Writing
- Relational Database Design
- Business Analytics
- Data Exploration
- Window Functions
- Query Optimization
- Performance Tuning
- Analytical Thinking

---

# 👩‍💻 Author

**Bhumi Shah**

Computer Science Engineering Student

Interested in:
- Data Analytics
- Machine Learning
- SQL
- Business Intelligence

---

# ⭐ If you found this project useful, consider giving it a star!