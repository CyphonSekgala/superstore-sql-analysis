USE sales_project;
GO

-- Preview data
SELECT TOP 10 *
FROM train;
GO

-- Total rows
SELECT COUNT(*) AS total_rows
FROM train;
GO

-- Sales by Region
SELECT 
    Region,
    ROUND(SUM(Sales),2) AS total_sales
FROM train
GROUP BY Region
ORDER BY total_sales DESC;
GO

-- Sales by Category
SELECT 
    Category,
    ROUND(SUM(Sales),2) AS total_sales
FROM train
GROUP BY Category
ORDER BY total_sales DESC;
GO

-- Top 10 Customers
SELECT TOP 10
    Customer_NAME,
    ROUND(SUM(Sales),2) AS total_sales
FROM train
GROUP BY Customer_NAME
ORDER BY total_sales DESC;
GO


-- Sales by year and region
SELECT YEAR(order_date_clean) AS yr, Region, ROUND(SUM(Sales),2) AS total_sales
FROM train
GROUP BY YEAR(order_date_clean), Region
ORDER BY yr, Region;

-- Share of sales held by the top 10 customers
WITH c AS (
  SELECT Customer_NAME, SUM(Sales) AS s FROM train GROUP BY Customer_NAME
)
SELECT ROUND(SUM(s) * 100.0 / (SELECT SUM(Sales) FROM train), 1) AS top10_pct
FROM (SELECT TOP 10 s FROM c ORDER BY s DESC) t;

-- Average order value
SELECT ROUND(SUM(Sales) / COUNT(DISTINCT Order_ID), 2) AS avg_order_value FROM train;

-- Strongest and weakest months across all years
SELECT MONTH(order_date_clean) AS month_no, ROUND(SUM(Sales),2) AS total_sales
FROM train
GROUP BY MONTH(order_date_clean)
ORDER BY total_sales DESC;