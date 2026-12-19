USE sales_project;
GO

-- 0. See the real column names first (edit the checks below if any name differs)
SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'train';
GO

-- 1. Size of the table
SELECT COUNT(*) AS total_rows FROM train;
GO

-- 2. Add one proper date column (skipped if it already exists), then fill it
IF COL_LENGTH('train', 'order_date_clean') IS NULL
    ALTER TABLE train ADD order_date_clean DATE;
GO

-- Note: Order_Date was already imported as DATE, so order_date_clean mirrors it. The check below confirms every value is a valid date (not_converted = 0).

UPDATE train
SET order_date_clean = TRY_CONVERT(DATE, ORDER_Date, 103);
GO

-- 3. How many dates converted, and how many did not
SELECT COUNT(*) AS total_rows,
       COUNT(order_date_clean) AS converted,
       COUNT(*) - COUNT(order_date_clean) AS not_converted
FROM train;
GO

-- 4. Date range covered by the data
SELECT MIN(order_date_clean) AS first_order,
       MAX(order_date_clean) AS last_order
FROM train;
GO

-- 5. Missing or invalid values
SELECT
  SUM(CASE WHEN Sales IS NULL OR Sales <= 0 THEN 1 ELSE 0 END) AS bad_sales,
  SUM(CASE WHEN Region IS NULL OR Region = '' THEN 1 ELSE 0 END) AS missing_region,
  SUM(CASE WHEN Customer_NAME IS NULL OR Customer_NAME = '' THEN 1 ELSE 0 END) AS missing_customer
FROM train;
GO

-- Only 6 columns are loaded (no product ID), so repeated rows may be separate line items. Checked against the source CSV: [add your result].
-- 6. Possible duplicate rows
-- If your table has a Product_ID column, add it to both lists below.
SELECT Order_ID, Customer_NAME, Sales, COUNT(*) AS copies
FROM train
GROUP BY Order_ID, Customer_NAME, Sales
HAVING COUNT(*) > 1;
GO

-- Region share of total sales
SELECT Region, ROUND(SUM(Sales),2) AS total_sales,
       ROUND(SUM(Sales) * 100.0 / SUM(SUM(Sales)) OVER (), 1) AS pct_of_total
FROM train GROUP BY Region ORDER BY total_sales DESC;

-- Category share of total sales
SELECT Category, ROUND(SUM(Sales),2) AS total_sales,
       ROUND(SUM(Sales) * 100.0 / SUM(SUM(Sales)) OVER (), 1) AS pct_of_total
FROM train GROUP BY Category ORDER BY total_sales DESC;

-- Sales by year
SELECT YEAR(order_date_clean) AS yr, ROUND(SUM(Sales),2) AS total_sales
FROM train GROUP BY YEAR(order_date_clean) ORDER BY yr;