USE sales_project;
GO

-- Monthly sales trend
SELECT FORMAT(order_date_clean, 'yyyy-MM') AS month,
       ROUND(SUM(Sales), 2) AS total_sales
FROM train
GROUP BY FORMAT(order_date_clean, 'yyyy-MM')
ORDER BY month;
GO