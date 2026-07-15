-- ============================================
-- Task 2: SQL Queries for Business Intelligence
-- ============================================

-- 1. Display all records
SELECT * FROM sales_data;

-- 2. Total Sales
SELECT SUM(Sales) AS Total_Sales
FROM sales_data;

-- 3. Total Quantity Sold
SELECT SUM(Quantity) AS Total_Quantity
FROM sales_data;

-- 4. Average Price
SELECT AVG(Price) AS Average_Price
FROM sales_data;

-- 5. Top 5 Products by Sales
SELECT Product, SUM(Sales) AS Total_Sales
FROM sales_data
GROUP BY Product
ORDER BY Total_Sales DESC
LIMIT 5;

-- 6. Sales by Category
SELECT Category, SUM(Sales) AS Total_Sales
FROM sales_data
GROUP BY Category
ORDER BY Total_Sales DESC;

-- 7. Sales by Region
SELECT Region, SUM(Sales) AS Total_Sales
FROM sales_data
GROUP BY Region
ORDER BY Total_Sales DESC;

-- 8. Number of Orders by Customer
SELECT Customer, COUNT(Order_ID) AS Total_Orders
FROM sales_data
GROUP BY Customer
ORDER BY Total_Orders DESC;

-- 9. Monthly Sales Trend
SELECT Date, SUM(Sales) AS Daily_Sales
FROM sales_data
GROUP BY Date
ORDER BY Date;

-- 10. Highest Selling Product Category
SELECT Category, SUM(Sales) AS Total_Sales
FROM sales_data
GROUP BY Category
ORDER BY Total_Sales DESC
LIMIT 1;

-- 11. Highest Revenue Region
SELECT Region, SUM(Sales) AS Revenue
FROM sales_data
GROUP BY Region
ORDER BY Revenue DESC
LIMIT 1;

-- 12. Top 10 Customers by Sales
SELECT Customer, SUM(Sales) AS Total_Sales
FROM sales_data
GROUP BY Customer
ORDER BY Total_Sales DESC
LIMIT 10;