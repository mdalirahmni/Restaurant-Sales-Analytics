CREATE DATABASE RESTAURANT_SALES;
USE RESTAURANT_SALES;
-- DISPLAY AVAILABLE TABLES
SHOW TABLES;
-- CHECK THE TOTAL NUMBER OF RECORDS
SELECT COUNT(*) TOTAL_RECORDS
FROM restaurant_sales;
-- CHECK COLUMN NAMES AND DATA TYPES
DESCRIBE restaurant_sales;
-- CHECK THE ORDER DATE FORMAT
SELECT ORDER_DATE
FROM restaurant_sales
LIMIT 10;
-- CHANGE THE ORDER_DATE DATA TYPE FROM TEXT TO DATE
ALTER TABLE restaurant_sales
MODIFY COLUMN ORDER_DATE DATE;
-- VERIFY THE UPDATED DATA TYPE
DESCRIBE restaurant_sales;
-- DISPLAY ALL AVAILABLE TABLES
-- CHECK THE TOTAL NUMBER OF CUSTOMER RESCORDS 
SELECT COUNT(*) AS TOTAL_CUSTOMERS
-- CHECK THE TOTAL NUMBER OF RESTAURANT RECORDS
SELECT COUNT(*) AS TOTAL_RESTAURANT
-- check duplicate order ids
select order_id, count(*) as 
duplicate_count
from restaurant_sales
group by order_id
having count(*) > 1;
-- check missing values in important columns 
-- Check missing values in important columns
SELECT
    COUNT(*) - COUNT(Order_ID) AS Missing_Order_ID,
    COUNT(*) - COUNT(Order_Date) AS Missing_Date,
    COUNT(*) - COUNT(Customer_ID) AS Missing_Customer_ID,
    COUNT(*) - COUNT(Restaurant_ID) AS Missing_Restaurant_ID,
    COUNT(*) - COUNT(Net_Revenue_INR) AS Missing_Revenue,
    COUNT(*) - COUNT(Customer_Rating) AS Missing_Rating,
    COUNT(*) - COUNT(Delivery_Time_Mins) AS Missing_Delivery_Time
FROM restaurant_sales;
-- Combine sales, customer and restaurant data
SELECT
    -- Table A: Sales data
    A.Order_ID,
    A.Order_Date,
    A.Customer_ID,
    A.Restaurant_ID,
    A.Net_Revenue_INR,
    A.Profit_INR,

    -- Table B: Customer data
    B.Customer_City,
    B.Customer_Segment,

    -- Table C: Restaurant data
    C.Restaurant_Name,
    C.City,
    C.Cuisine

FROM restaurant_sales AS A
INNER JOIN customers AS B
ON A.Customer_ID = B.Customer_ID
INNER JOIN restaurants AS C
ON A.Restaurant_ID = C.Restaurant_ID
LIMIT 10;
-- Verify total records after joining all three tables
SELECT COUNT(*) AS Total_Joined_Records
FROM restaurant_sales AS A
INNER JOIN customers AS B
ON A.Customer_ID = B.Customer_ID
INNER JOIN restaurants AS C
ON A.Restaurant_ID = C.Restaurant_ID;
-- Verify unique order IDs after joining all three tables
SELECT COUNT(DISTINCT A.Order_ID) AS Unique_Orders
FROM restaurant_sales AS A
INNER JOIN customers AS B
ON A.Customer_ID = B.Customer_ID
INNER JOIN restaurants AS C
ON A.Restaurant_ID = C.Restaurant_ID;
-- Calculate total revenue from completed orders
SELECT ROUND(SUM(Net_Revenue_INR), 2) AS Total_Revenue
FROM restaurant_sales
WHERE Order_Status = 'Completed';
-- Calculate total profit from completed orders
SELECT ROUND(SUM(Profit_INR), 2) AS Total_Profit
FROM restaurant_sales
WHERE Order_Status = 'Completed';
-- Calculate the total number of orders
SELECT COUNT(Order_ID) AS Total_Orders
FROM restaurant_sales;
-- Calculate average order value for completed orders
SELECT ROUND(AVG(Net_Revenue_INR), 2) AS AOV
FROM restaurant_sales
WHERE Order_Status = 'Completed';
-- Calculate total unique customers
SELECT COUNT(DISTINCT Customer_ID) AS Total_Customers
FROM restaurant_sales;
-- Calculate profit margin percentage
SELECT ROUND(
    SUM(Profit_INR) * 100 /
    NULLIF(SUM(Net_Revenue_INR), 0), 2
) AS Profit_Margin
FROM restaurant_sales
WHERE Order_Status = 'Completed';
-- Calculate average customer rating
SELECT ROUND(AVG(Customer_Rating), 2) AS Average_Rating
FROM restaurant_sales
WHERE Order_Status = 'Completed';
-- Calculate total completed orders
SELECT COUNT(*) AS Completed_Orders
FROM restaurant_sales
WHERE Order_Status = 'Completed';
-- Calculate order cancellation percentage
SELECT ROUND(
    SUM(CASE
        WHEN Order_Status = 'Cancelled' THEN 1
        ELSE 0
    END) * 100.0 / COUNT(*), 2
) AS Cancellation_Rate
FROM restaurant_sales;
-- Identify the top 5 restaurants by revenue
SELECT
    C.Restaurant_Name,
    ROUND(SUM(A.Net_Revenue_INR), 2) AS Total_Revenue
FROM restaurant_sales AS A
INNER JOIN restaurants AS C
ON A.Restaurant_ID = C.Restaurant_ID
WHERE A.Order_Status = 'Completed'
GROUP BY C.Restaurant_ID, C.Restaurant_Name
ORDER BY Total_Revenue DESC
LIMIT 5;
-- Identify the top 5 restaurants by profit
SELECT
    C.Restaurant_Name,
    ROUND(SUM(A.Profit_INR), 2) AS Total_Profit
FROM restaurant_sales AS A
INNER JOIN restaurants AS C
ON A.Restaurant_ID = C.Restaurant_ID
WHERE A.Order_Status = 'Completed'
GROUP BY C.Restaurant_ID, C.Restaurant_Name
ORDER BY Total_Profit DESC
LIMIT 5;
-- Calculate total revenue by cuisine
SELECT
    C.Cuisine,
    ROUND(SUM(A.Net_Revenue_INR), 2) AS Total_Revenue
FROM restaurant_sales AS A
INNER JOIN restaurants AS C
ON A.Restaurant_ID = C.Restaurant_ID
WHERE A.Order_Status = 'Completed'
GROUP BY C.Cuisine
ORDER BY Total_Revenue DESC;
-- Calculate total revenue by restaurant city
SELECT
    C.City,
    ROUND(SUM(A.Net_Revenue_INR), 2) AS Total_Revenue
FROM restaurant_sales AS A
INNER JOIN restaurants AS C
ON A.Restaurant_ID = C.Restaurant_ID
WHERE A.Order_Status = 'Completed'
GROUP BY C.City
ORDER BY Total_Revenue DESC;
-- Analyse monthly revenue trends
SELECT
    YEAR(Order_Date) AS Sales_Year,
    MONTH(Order_Date) AS Sales_Month,
    ROUND(SUM(Net_Revenue_INR), 2) AS Total_Revenue
FROM restaurant_sales
WHERE Order_Status = 'Completed'
GROUP BY YEAR(Order_Date), MONTH(Order_Date)
ORDER BY Sales_Year, Sales_Month;
-- Calculate revenue by payment method
SELECT
    Payment_Method,
    COUNT(*) AS Total_Orders,
    ROUND(SUM(Net_Revenue_INR), 2) AS Total_Revenue
FROM restaurant_sales
WHERE Order_Status = 'Completed'
GROUP BY Payment_Method
ORDER BY Total_Revenue DESC;
-- Analyse revenue by customer segment
SELECT
    B.Customer_Segment,
    COUNT(A.Order_ID) AS Total_Orders,
    ROUND(SUM(A.Net_Revenue_INR), 2) AS Total_Revenue
FROM restaurant_sales AS A
INNER JOIN customers AS B
ON A.Customer_ID = B.Customer_ID
WHERE A.Order_Status = 'Completed'
GROUP BY B.Customer_Segment
ORDER BY Total_Revenue DESC;
-- Analyse revenue by order channel
SELECT
    Order_Channel,
    COUNT(*) AS Total_Orders,
    ROUND(SUM(Net_Revenue_INR), 2) AS Total_Revenue
FROM restaurant_sales
WHERE Order_Status = 'Completed'
GROUP BY Order_Channel
ORDER BY Total_Revenue DESC;
-- Analyse orders by status
SELECT
    Order_Status,
    COUNT(*) AS Total_Orders
FROM restaurant_sales
GROUP BY Order_Status
ORDER BY Total_Orders DESC;
-- Calculate average delivery time for completed deliveries
SELECT
    ROUND(AVG(Delivery_Time_Mins), 2) AS Average_Delivery_Time
FROM restaurant_sales
WHERE Order_Channel = 'Delivery'
AND Order_Status = 'Completed'
AND Delivery_Time_Mins > 0;