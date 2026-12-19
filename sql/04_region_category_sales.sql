USE sales_project;
GO

SELECT 
    Region,
    Category,
    ROUND(SUM(Sales),2) AS total_sales
FROM train
GROUP BY Region, Category
ORDER BY total_sales DESC;
GO