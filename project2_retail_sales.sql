-- Project 2: SQL and Business Metrics Analysis
-- Dataset: supermarket_sales_cleaned.csv (1,000 rows, 17 columns)
-- Compatible query syntax: SQLite; most queries also work in MySQL.
-- For MySQL, run the CREATE DATABASE / USE statements below, then import the CSV.
CREATE DATABASE IF NOT EXISTS retail_business_analysis;
USE retail_business_analysis;

-- Table creation for MySQL. If you use SQLite, the included retail_sales.db already has this table.
CREATE TABLE IF NOT EXISTS retail_sales (
    invoice_id VARCHAR(20) PRIMARY KEY,
    branch VARCHAR(5),
    city VARCHAR(50),
    customer_type VARCHAR(20),
    gender VARCHAR(10),
    product_line VARCHAR(80),
    unit_price DECIMAL(10,2),
    quantity INT,
    tax_5_percent DECIMAL(12,4),
    total_sales DECIMAL(12,4),
    sale_date DATE,
    sale_time TIME,
    payment_method VARCHAR(30),
    cost_of_goods_sold DECIMAL(12,2),
    gross_margin_percentage DECIMAL(12,9),
    gross_income DECIMAL(12,4),
    rating DECIMAL(3,1)
);

-- NOTE: Import supermarket_sales_cleaned.csv into retail_sales using your SQL tool's Import Wizard.
-- Then run the practice queries below. For SQLite, open retail_sales.db and run the query section.

-- 01 Display All Records
SELECT * FROM retail_sales;

-- 02 Product Categories
SELECT DISTINCT product_line FROM retail_sales ORDER BY product_line;

-- 03 Unique Categories
SELECT DISTINCT product_line AS category FROM retail_sales ORDER BY category;

-- 04 Unique Regions Cities
SELECT DISTINCT city AS region FROM retail_sales ORDER BY region;

-- 05 Transactions Selected Region
SELECT * FROM retail_sales WHERE city = 'Yangon' ORDER BY sale_date;

-- 06 Sales Above Threshold
SELECT invoice_id, city, product_line, total_sales FROM retail_sales WHERE total_sales > 500 ORDER BY total_sales DESC;

-- 07 Sales High To Low
SELECT invoice_id, product_line, total_sales FROM retail_sales ORDER BY total_sales DESC;

-- 08 Sales Low To High
SELECT invoice_id, product_line, total_sales FROM retail_sales ORDER BY total_sales ASC;

-- 09 Transaction Count
SELECT COUNT(*) AS total_transactions FROM retail_sales;

-- 10 Total Sales
SELECT ROUND(SUM(total_sales), 2) AS total_sales FROM retail_sales;

-- 11 Total Profit
SELECT ROUND(SUM(gross_income), 2) AS total_profit FROM retail_sales;

-- 12 Average Transaction Sales
SELECT ROUND(AVG(total_sales), 2) AS average_transaction_sales FROM retail_sales;

-- 13 Highest Sales
SELECT MAX(total_sales) AS highest_sales FROM retail_sales;

-- 14 Lowest Sales
SELECT MIN(total_sales) AS lowest_sales FROM retail_sales;

-- 15 Category Wise Sales
SELECT product_line, ROUND(SUM(total_sales), 2) AS total_sales FROM retail_sales GROUP BY product_line ORDER BY total_sales DESC;

-- 16 City Wise Sales
SELECT city, ROUND(SUM(total_sales), 2) AS total_sales FROM retail_sales GROUP BY city ORDER BY total_sales DESC;

-- 17 Product Line Quantity
SELECT product_line, SUM(quantity) AS quantity_sold FROM retail_sales GROUP BY product_line ORDER BY quantity_sold DESC;

-- 18 Category Wise Profit
SELECT product_line, ROUND(SUM(gross_income), 2) AS total_profit FROM retail_sales GROUP BY product_line ORDER BY total_profit DESC;

-- 19 City Transaction Count
SELECT city, COUNT(*) AS transaction_count FROM retail_sales GROUP BY city ORDER BY transaction_count DESC;

-- 20 Highest Selling Category
SELECT product_line, ROUND(SUM(total_sales), 2) AS total_sales FROM retail_sales GROUP BY product_line ORDER BY SUM(total_sales) DESC LIMIT 1;

-- Verification: imported row count
SELECT COUNT(*) AS imported_records FROM retail_sales;
-- Column definitions: SQLite: PRAGMA table_info(retail_sales);
-- MySQL: DESCRIBE retail_sales;