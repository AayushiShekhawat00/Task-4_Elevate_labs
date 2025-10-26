CREATE DATABASE ecommerce
USE ecommerce
SELECT * from data

SELECT * 
FROM data
WHERE Country = 'EIRE'

SELECT * 
FROM data 
ORDER BY Quantity DESC

SELECT SUM(Quantity) AS Total_Quantity, AVG(UnitPrice) AS Avg_price, Country
FROM data 
GROUP BY Country
ORDER BY Total_Quantity DESC

SHOW INDEXES FROM data

SELECT Country, SUM(Quantity * UnitPrice) AS total_amount
FROM data
GROUP BY Country
SELECT * FROM country_sales_summary

SELECT Country , SUM(Quantity * UnitPrice) AS Country_total,
       (SELECT AVG(Quantity * UnitPrice) From data) AS overall_avg
FROM data 
GROUP BY Country