--sql retail sales analysis- p1
create database sql_p2;


create table retail_sales(
     transactions_id INT PRIMARY KEY,
     sale_date DATE,
     sale_time TIME,
     customer_id INT,
     gender VARCHAR(10),
     age INT,
     category VARCHAR (30),
     quantiy INT,	
	 price_per_unit float,
     cogs float,
     total_sale float
    );

SELECT * FROM Retail_sales
LIMIT 10;

SELECT COUNT(*) FROM RETAIL_SALES;

--DATA CLEANING

SELECT * FROM Retail_sales;
where 
     transactions_id is null
	 or
	 sale_date is null
	 or
	 sale_time is null
	 or
	 customer_id is null
	 or
	 gender is null
	 or
	 category is null
	 or
	 quantiy is null
	 or
	 price_per_unit is null
	 or
	 cogs is null
	 or
	 total_sale is null;
	 
	--
	
	delete from retail_sales
	where
	      
     transactions_id is null
	 or
	 sale_date is null
	 or
	 sale_time is null
	 or
	 customer_id is null
	 or
	 gender is null
	 or
	 category is null
	 or
	 quantiy is null
	 or
	 price_per_unit is null
	 or
	 cogs is null
	 or
	 total_sale is null;
	 

-- DATA EXPLORATION


	-- HOW MANY SALES WE HAVE?

	select COUNT(*) as total_sale from retail_sales; 


	--
	-- HOW MANY customerS WE HAVE?

	select COUNT(*) as customer_id from retail_sales;


	--
	-- HOW MANy unique customers WE HAVE?

	select distinct customer_id as total_sale from retail_sales;

	select distinct category as total_sale from retail_sales;




	--DATA ANALYTICS BUSINESS KEY PROBLEMS'


-- Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05
-- Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 10 in the month of Nov-2022
-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.
-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales 
-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.
-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)



ANSWERS

Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05
	
	SELEct * FROM REtail_sales
	where sale_date = '2022-11-05';


Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 10 in the month of Nov-2022


    select * from retail_sales
	where 
	category = 'Clothing'
	AND
    to_char(sale_date, 'YYYY-MM') = '2022-11'
	AND
    Quantiy >=4



 Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.

  select
   category,
   sum(total_sale) as net_sale
   from retail_sales
   group by 1
 


 Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.

    select
    ROUND(AVG(age),2) as avg_age
	from retail_sales
	where category = 'Beauty'
  


Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.



select * from retail_sales
where
total_sale>1000
limit 20;


Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.


select 
      category,
	  Gender,
	  count(*) as total_trans
from Retail_sales
      group by 
      Category,
      Gender


Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year


select 
   Extract(year from sale_date)as year,
   Extract(month from sale_date) as month,
   AVG(total_sale) as avg_sale
from retail_sales
group by 1, 2
order by 1, 3 desc


-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales 


   select customer_id,
   sum(total_sale) as total_sales
   from retail_sales
   group by 1
   Order by 2 desc
   limit 5;

 

-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.


select 
    category,
    count(Distinct customer_id) as count_unique_customer
from retail_sales
group by category


-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)

    select *,
	       case 
		      when extract(Hour from sale_time) < 12 then 'Morining'
			  when extract(Hour from sale_time) between 12 and 17 then 'Afternoon'
			  else 'Evening'
			End as shift
	from retail_sales
	