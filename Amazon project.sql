CREATE DATABASE IF NOT EXISTS amazon_sales_project;

USE amazon_sales_project;
SELECT *
FROM amazon_sales
LIMIT 10;

rename table amazon_cleaned_data to amazon_sales;

drop table amazon_cleaned_data;

USE amazon_sales_project;

SELECT COUNT(DISTINCT `Order ID`) AS Total_Orders
FROM amazon_sales;

SELECT
    ROUND(SUM(Amount), 2) AS Total_Sales
FROM amazon_sales
WHERE Status NOT LIKE '%Cancelled%';

SELECT
    Category,
    ROUND(SUM(Amount), 2) AS Total_Sales
FROM amazon_sales
WHERE Status NOT LIKE '%Cancelled%'
GROUP BY Category
ORDER BY Total_Sales DESC;

SELECT
    SKU,
    SUM(Qty) AS Total_Quantity
FROM amazon_sales
WHERE Status NOT LIKE '%Cancelled%'
GROUP BY SKU
ORDER BY Total_Quantity DESC
LIMIT 10;

SELECT
    `ship-state` AS State,
    ROUND(SUM(Amount), 2) AS Total_Sales
FROM amazon_sales
WHERE Status NOT LIKE '%Cancelled%'
GROUP BY `ship-state`
ORDER BY Total_Sales DESC
LIMIT 10;

USE amazon_sales_project;

WITH MonthlySales AS (
    SELECT
        DATE_FORMAT(
            STR_TO_DATE(`Date`, '%Y-%m-%d'),
            '%Y-%m'
        ) AS Month,
        SUM(Amount) AS Total_Sales
    FROM amazon_sales
    WHERE Status NOT LIKE '%Cancelled%'
    GROUP BY Month
)

SELECT *
FROM MonthlySales
ORDER BY Month;

SELECT
    SKU,
    SUM(Qty) AS Total_Quantity,
    DENSE_RANK() OVER (
        ORDER BY SUM(Qty) DESC
    ) AS Product_Rank
FROM amazon_sales
WHERE Status NOT LIKE '%Cancelled%'
GROUP BY SKU;

SELECT
    `ship-state` AS State,
    SUM(Amount) AS Total_Sales,
    DENSE_RANK() OVER (
        ORDER BY SUM(Amount) DESC
    ) AS State_Rank
FROM amazon_sales
WHERE Status NOT LIKE '%Cancelled%'
GROUP BY `ship-state`;

SELECT
    Status,
    COUNT(*) AS Total_Records,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM amazon_sales),
        2
    ) AS Percentage
FROM amazon_sales
GROUP BY Status
ORDER BY Total_Records DESC;
