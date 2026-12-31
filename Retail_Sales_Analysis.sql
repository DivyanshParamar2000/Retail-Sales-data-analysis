USE retail_sales_analysis;

-- 1. Total Orders
SELECT COUNT(*) AS Total_Orders
FROM retail_sales_data;

-- 2. Total Revenue and Profit
SELECT
    SUM(Revenue) AS Total_Revenue,
    SUM(Profit) AS Total_Profit
FROM retail_sales_data;

-- 3. Region-wise Sales
SELECT Region, SUM(Revenue) AS Total_Revenue
FROM retail_sales_data
GROUP BY Region
ORDER BY Total_Revenue DESC;

-- 4. Category-wise Sales
SELECT Category, SUM(Revenue) AS Total_Revenue
FROM retail_sales_data
GROUP BY Category
ORDER BY Total_Revenue DESC;

-- 5. Product-wise Performance
SELECT Product,
       SUM(Quantity) AS Units_Sold,
       SUM(Revenue) AS Total_Revenue,
       SUM(Profit) AS Total_Profit
FROM retail_sales_data
GROUP BY Product
ORDER BY Total_Revenue DESC;

-- 6. Monthly Sales Trend
SELECT
    DATE_FORMAT(STR_TO_DATE(Order_Date,'%Y-%m-%d'),'%Y-%m') AS Sales_Month,
    SUM(Revenue) AS Monthly_Revenue,
    SUM(Profit) AS Monthly_Profit
FROM retail_sales_data
GROUP BY Sales_Month
ORDER BY Sales_Month;

-- 7. Product Revenue Contribution
SELECT Product,
       SUM(Revenue) AS Product_Revenue,
       ROUND(SUM(Revenue)*100 /
       (SELECT SUM(Revenue) FROM retail_sales_data),2)
       AS Revenue_Contribution_Percent
FROM retail_sales_data
GROUP BY Product
ORDER BY Revenue_Contribution_Percent DESC;