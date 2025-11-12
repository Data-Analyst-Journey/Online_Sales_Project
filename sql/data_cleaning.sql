--
========================================
=
--File:data_cleaning.sql
--purpose: Clean and standardize raw customer_data
--Author: Samaneh
--Date: 2025-11-12
--
========================================
=
--Create a table
CREATE TABLE customer_data (
       customer_id TEXT,
       product TEXT,
       category TEXT,
       date TEXT,
       quantity INTEGER,
       price REAL
);
SELECT * FROM customer_data LIMIT 10;


--Check for nulls or empty values
SELECT
    SUM(CASE WHEN customer_id IS NULL OR
TRIM(customer_id)='' THEN 1 ELSE 0
END) AS null_customer_id,
    SUM(CASE WHEN product IS NULL OR 
TRIM(product)='' THEN 1 ELSE 0 END)AS
null_product,
      SUM(CASE WHEN category IS NULL OR 
TRIM(category)='' THEN 1 ELSE 0 END) AS
null_category,
      SUM(CASE WHEN date IS NULL OR 
TRIM(date)='' THEN 1 ELSE 0 END)AS
null_date,
      SUM(CASE WHEN quantity IS NULL OR 
TRIM(quantity)='' THEN 1 ELSE 0 END) AS
null_quantity,
       SUM(CASE WHEN price IS NULL OR 
TRIM(price)='' THEN 1 ELSE 0 END) AS
null_price
FROM customer_data;

--Remove exact duplicate rows
DELETE FROM customer_data
WHERE rowid NOT IN (
  SELECT MIN(rowid)
  FROM customer_data
  GROUP BY customer_id, product,
category, date, quantity, price
);

--Standardize text columns
UPDATE customer_data
SET
    category=LOWER(TRIM(category)),
    product=LOWER(TRIM(product));
    
--Check for negative or zero values
SELECT * FROM customer_data
WHERE quantity <=0 or price <=0;

--Find invalid date formats
SELECT * FROM customer_data
WHERE strftime('%Y-%m-%d',date) IS
NULL;
   
--Data cleaning completed successfully.   