-- Total Sales
SELECT SUM(Sales) AS Total_Sales
FROM superstore
;

-- Total Profit
SELECT SUM(Profit) AS Total_Profit
FROM superstore
;

-- Category Wise Sales
SELECT Category,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Category
;

-- Top 5 Products
SELECT Product_Name, 
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Product_Name
ORDER BY Total_Sales Desc
LIMIT 5
; 

-- Region Wise Sales
SELECT Region,
SUM(Sales) AS Total_Sales,
SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY Region
;

-- 6) Monthly Sales Trend
SELECT MONTH(STR_TO_DATE(Order_Date,'%m/%d/%y')) AS Month,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Month
ORDER BY Month
;

-- Segment Analysis
SELECT Segment,
SUM(Sales) AS Total_Sales,
SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY Segment
;

-- Top 10 Cities by Sales
SELECT City, SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY City
ORDER BY Total_Sales DESC
LIMIT 10
;

-- Top 10 Customers by Sales
SELECT Customer_ID,Segment, SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Customer_ID, Segment
ORDER BY Total_Sales DESC
LIMIT 10
;

-- Top 10 States by Profit
SELECT State, SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY State
ORDER BY Total_Profit DESC
LIMIT 10
;

-- Sales by Ship Mode
SELECT Ship_Mode, SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Ship_Mode
;


-- Average Sales per Order
SELECT AVG(Order_Sales) AS Average_Order_Value
FROM (
    SELECT Order_ID,
           SUM(Sales) AS Order_Sales
    FROM superstore
    GROUP BY Order_ID
) AS Orders;

-- Top 5 Loss Making Products
SELECT Product_Name, SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY Product_Name
ORDER BY Total_Profit ASC
LIMIT 5
;

-- Discount vs Profit
SELECT Discount, SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY Discount
ORDER BY Discount
;

-- Product Ranking
SELECT Product_Name,
SUM(Sales) AS Total_Sales,
RANK() OVER(ORDER BY SUM(Sales) DESC) AS Sales_Rank
FROM superstore
GROUP BY Product_Name
;

-- Running Total Sales (Window Function)
SELECT
    Order_Date,
    Daily_Sales,
    SUM(Daily_Sales) OVER (ORDER BY Order_Date) AS Running_Total
FROM (
    SELECT
        STR_TO_DATE(Order_Date, '%m/%d/%y') AS Order_Date,
        SUM(Sales) AS Daily_Sales
    FROM superstore
    GROUP BY STR_TO_DATE(Order_Date, '%m/%d/%y')
) AS DailySales;

-- CTE Example
WITH CategorySales AS(
SELECT Category,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Category
)
SELECT*
FROM CategorySales
ORDER BY Total_Sales DESC
;