USE [Pizza DB];

SELECT SUM(total_price) AS Total_Revenue
FROM   pizza_sales;

SELECT SUM(total_price) AS Total_Revenue,
       COUNT(DISTINCT order_id) AS Total_Orders,
       SUM(total_price) / COUNT(DISTINCT order_id) AS AVG_Order_Value
FROM   pizza_sales;

SELECT SUM(quantity) AS Total_pizza_sold
FROM   pizza_sales;

SELECT count(DISTINCT order_id) AS Total_Order
FROM   pizza_sales;

SELECT CAST(CAST(SUM(quantity) AS DECIMAL(10,2)) / 
CAST(COUNT(DISTINCT order_id) AS DECIMAL(10,2)) AS DECIMAL(10,2))
AS Avg_Pizzas_per_order
FROM pizza_sales


SELECT   DATENAME(DW, order_date) AS Order_Day,
         count(DISTINCT order_id) AS Total_orders
FROM     pizza_sales
GROUP BY DATENAME(DW, order_date)
ORDER BY Total_orders DESC;

SELECT   DATENAME(MONTH, order_date) AS Order_Day,
         count(DISTINCT order_id) AS Total_orders
FROM     pizza_sales
GROUP BY DATENAME(MONTH, order_date)
ORDER BY Total_orders DESC;


SELECT   pizza_category AS Pizza_Category,
         CAST (sum(total_Price) AS DECIMAL (10, 2)) AS Total_Revenue,
         CAST ((sum(total_price) / (SELECT SUM(total_price)
                                    FROM   pizza_sales)) * 100.0 AS DECIMAL (10, 2)) AS PCT
FROM     pizza_sales
GROUP BY pizza_category
ORDER BY PCT DESC;



SELECT   pizza_size AS Pizza_Size,
         CAST (sum(total_Price) AS DECIMAL (10, 2)) AS Total_Revenue,
         CAST ((sum(total_price) / (SELECT SUM(total_price)
                                    FROM   pizza_sales)) * 100.0 AS DECIMAL (10, 2)) AS PCT
FROM     pizza_sales
GROUP BY pizza_size
ORDER BY PCT DESC;

SELECT pizza_category, SUM(quantity) as Total_Quantity_Sold
FROM pizza_sales
GROUP BY pizza_category
ORDER BY Total_Quantity_Sold DESC


SELECT   TOP 5 pizza_name,
               CAST(SUM(total_price) as decimal (10,1)) as Total_Revenue
FROM     pizza_sales
GROUP BY pizza_name
ORDER BY Total_Revenue DESC;

SELECT   TOP 5 pizza_name,
               CAST(SUM(total_price) as decimal (10,1)) as Total_Revenue
FROM     pizza_sales
GROUP BY pizza_name
ORDER BY Total_Revenue ASC;

SELECT Top 5 pizza_name, SUM(quantity) AS Total_Pizza_Sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Pizza_Sold DESC


SELECT Top 5 pizza_name, SUM(quantity) AS Total_Pizza_Sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Pizza_Sold DESC


SELECT Top 5 pizza_name, SUM(quantity) AS Total_Pizza_Sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Pizza_Sold DESC


SELECT Top 5 pizza_name, SUM(quantity) AS Total_Pizza_Sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Pizza_Sold DESC
