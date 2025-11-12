

--
==========================================
=
--File: data_analysis.sql
--Purpose: Analyze cleaned online sales data
--Author: Samaneh
--Date: 2025-11-12
--
=
===========================================
-------------------------------------------
--1 Add a calculated column for total sales amount
-------------------------------------------
ALTER TABLE customer_data
ADD COLUMN total_amount REAL;


--Fill the new column with quantity * price
UPDATE customer_data
SET total_amount=quantity*price;

--------------------------------------------
--2 Overview of total and average sales
--------------------------------------------

--Total revenue across all transactions

SELECT 
     ROUND(SUM(total_amount), 2) AS total_revenue,
     ROUND(AVG(total_amount),2) AS avg_sale_value
FROM customer_data;

--------------------------------------------
----------
--3 Total sales per category
--------------------------------------------
----------
SELECT 
    category,
    ROUND(SUM(total_amount),2) AS total_revenue,
    ROUND(AVG(total_amount),2) AS avg_sale_value,
    COUNT(*) AS total_orders
FROM customer_data
GROUP BY category
ORDER BY total_revenue DESC;

---------------------------------------------
-----------------
--4 Top 10 best-selling products by revenue
-----------------
---------------------------------------------
SELECT 
    product,
    ROUND(SUM(total_amount), 2) AS total_revenue,   
    SUM(quantity) AS total_quantity_sold
FROM customer_data
GROUP BY product
ORDER BY total_revenue DESC
LIMIT 10;

--------------------------------------------
------------
--5 Average order value (AOV) per customer
------------
--------------------------------------------
SELECT 
     customer_id,
     ROUND(AVG(total_amount),2) AS avg_order_value,
     SUM(total_amount) AS total_spent,
     COUNT(*) AS total_orders
FROM customer_data
GROUP BY customer_id
ORDER BY total_spent DESC;

-----------------------------------------------
-------------
--6 Monthly sales trend
-------------
-----------------------------------------------
--Extract month and year from date and group sales by month

SELECT
     STRFTIME('%Y-%m',date) AS month,
     ROUND(SUM(total_amount),2) AS monthly_revenue,
     COUNT(*) AS total_orders
FROM customer_data
GROUP BY month
ORDER BY month;

-------------------------------------------------
--------------
--7 Most profitable category (for insights)
-------------
---------------------------------------------------
SELECT
    category,
    ROUND(SUM(total_amount),2) AS total_revenue,
    ROUND(SUM(total_amount)*100.0/(SELECT SUM(total_amount)
    FROM customer_data),2) AS revenue_share_percentage
FROM customer_data
GROUP BY category
ORDER BY total_revenue DESC;

---------------------------------------------------
-------------
--End of analysis 
--Data is ready for visualization or reporting
-----------------------------------------------------                    