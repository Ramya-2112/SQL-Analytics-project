
/*
===============================================================================
Dimensions Exploration
===============================================================================
Purpose:
    - To explore the structure of dimension tables.
	
SQL Functions Used:
    - DISTINCT
    - ORDER BY
===============================================================================*/
--explore all countries our customers 
select Distinct country from gold.dim_customers

-- explore all project categories "The major divisions"

select distinct 
    category, 
    sub_category, 
    product_name 
from gold.dim_products
order by 1,2,3
