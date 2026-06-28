create database sales_db;
use sales_db;
SELECT SUM(Sales) AS Total_Sales
FROM sales;
SELECT AVG(Sales) AS Average_Sales
FROM sales;
SELECT Category,
       SUM(Sales) AS Total_Sales
FROM sales
GROUP BY Category
ORDER BY Total_Sales DESC;
SELECT Region,
       SUM(Sales) AS Total_Sales
FROM sales
GROUP BY Region
ORDER BY Total_Sales DESC;
SELECT `Customer Name`,
       SUM(Sales) AS Total_Sales
FROM sales
GROUP BY `Customer Name`
ORDER BY Total_Sales DESC
LIMIT 10;
SELECT `Product Name`,
       SUM(Sales) AS Total_Sales
FROM sales
GROUP BY `Product Name`
ORDER BY Total_Sales DESC
LIMIT 10;
SELECT MONTH(`Order Date`) AS Month_Number,
       SUM(Sales) AS Total_Sales
FROM sales
GROUP BY MONTH(`Order Date`)
ORDER BY Month_Number;
SELECT State,
       SUM(Sales) AS Total_Sales
FROM sales
GROUP BY State
ORDER BY Total_Sales DESC;
WITH RegionSales AS
(
    SELECT Region,
           SUM(Sales) AS Total_Sales
    FROM sales
    GROUP BY Region
)

SELECT *
FROM RegionSales;
SELECT `Product Name`,
       Sales,
       RANK() OVER (ORDER BY Sales DESC) AS Rank_No
FROM sales;