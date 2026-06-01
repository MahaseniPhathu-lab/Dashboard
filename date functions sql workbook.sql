-- Databricks notebook source
SELECT COUNT(DISTINCT `Customer ID`) AS unique_customers, --I am counting diffrent customers in my table

Date,

YEAR(Date) AS trans_year, --Extracts the year from the date column 

MONTH(Date) AS trans_month, --Extracts the month from the date column
MONTHNAME(Date) AS trans_month_name, --Extract the month name from the date column

DAY(Date) AS trans_day, --Extracts the day from the date column
DAYNAME(Date) AS trans_day_name, --Extract the day name from the date column

SUM(`Total amount`) AS revenue, -- Calculate the total revenue

`product category`

FROM retail.sales.retail_sales_dataset 

GROUP BY ALL; --Grouping my data based on all the columns that are not aggregated in my select statements

