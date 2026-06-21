USE Retail_Sales_Project;
--DISPLAY ALL RECORDS--
SELECT *FROM Retail_Sales;
--TOTAL SALES --
SELECT SUM(Sales) AS Total_Sales FROM Retail_Sales;
--TOP 10 PRODUCT BY REVENUE--
SELECT  TOP 10 Product,SUM(Sales) AS Revenue FROM Retail_Sales GROUP BY Product ORDER BY Revenue DESC;
--COUNTRYWISE HIGHEST SALES--
SELECT TOP 1 Country,SUM(Sales) AS Total_Sales FROM Retail_Sales GROUP BY Country ORDER BY Total_Sales DESC;
--PRODUCT CONTRIBUTE MORE PROFIT--
SELECT PRODUCT,SUM(Profit) AS Total_Profit FROM Retail_Sales GROUP BY product ORDER BY Total_Profit DESC
--BEST PERFORMING MONTH--
SELECT TOP 1 [Month Number] AS Month,SUM(Sales) AS Total_Sales FROM Retail_Sales GROUP BY [Month Number] ORDER BY Total_Sales DESC;
--PRODUCT WITH HIGHEST DISCOUNT--
SELECT Product,
       SUM(Discounts) AS Total_Discount
FROM Retail_Sales
GROUP BY Product
ORDER BY Total_Discount DESC;
--COUNTRY WISE PROFIT MARGIN--
SELECT Country,
ROUND(
(SUM(Profit)*100.0/SUM(Sales)),2
) AS Profit_Margin
FROM Retail_Sales
GROUP BY Country
ORDER BY Profit_Margin DESC;
--RANK PRODUCT BY PROFIT--
SELECT Product,
       SUM(Profit) AS Total_Profit,
       RANK() OVER(
       ORDER BY SUM(Profit) DESC
       ) AS Product_Rank
FROM Retail_Sales
GROUP BY Product;
--TOP PRODUCT IN EACH COUNTRY--
WITH ProductSales AS
(
SELECT Country,Product,SUM(Sales) AS Revenue,ROW_NUMBER() OVER(PARTITION BY Country ORDER BY SUM(Sales) DESC) AS RN FROM Retail_Sales GROUP BY Country, Product
)
SELECT *
FROM ProductSales
WHERE RN = 1;
--DASHBOARD QUERY--
SELECT
COUNT(DISTINCT Product) AS Total_Products,
COUNT(DISTINCT Country) AS Total_Countries,
SUM(Sales) AS Total_Revenue,
SUM(Profit) AS Total_Profit,
SUM([Units Sold]) AS Units_Sold
FROM Retail_Sales;
--EXECUTIVE SUMMARY QUERY--
SELECT Year,SUM(Sales) AS Revenue,SUM(Profit) AS Profit,ROUND(SUM(Profit)*100.0/SUM(Sales),2) AS Profit_Margin FROM Retail_Sales GROUP BY Year ORDER BY Year;
--MONTH OVER MONTH GROWTH--
WITH MonthlySales AS
(
SELECT Year,[Month Number],SUM(Sales) AS Revenue FROM Retail_Sales GROUP BY Year, [Month Number]
)
SELECT *,LAG(Revenue) OVER(ORDER BY Year, [Month Number]) AS Previous_Month,ROUND(((Revenue -LAG(Revenue) OVER(ORDER BY Year, [Month Number]))*100.0)/LAG(Revenue) OVER(ORDER BY Year, [Month Number]),2) AS Growth_Percentage
FROM MonthlySales;
