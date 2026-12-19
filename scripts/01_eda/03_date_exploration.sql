/*
===============================================================================
Date Range Exploration 
===============================================================================
Purpose:
    - To determine the temporal boundaries of key data points.
    - To understand the range of historical data.

SQL Functions Used:
    - MIN(), MAX(), DATEDIFF()
===============================================================================
*/

-- find the date of the first and last order
-- How many years of sales are available
select
    min(order_date) as first_order_date,
    max(order_date) as last_order_date,
    datediff(year,min(order_date),max(order_date) ) as years_range
from gold.fact_sales

-- find the youngest and oldest customer
select 
    min(birthdate) as oldest_bithdate,
    datediff(year,min(birthdate),getdate() ) as Oldest_age,
    max(birthdate) as youngest_birthdate,
    datediff(year,max(birthdate),getdate() ) as youngest_age
from gold.dim_customers
