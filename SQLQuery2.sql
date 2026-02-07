CREATE DATABASE SQL_Project2;

CREATE TABLE sales_dat (
    transactions_id INT PRIMARY KEY,
    sale_date DATE,
    sale_time TIME,
    customer_id INT,
    gender VARCHAR(15),
    age INT,
    category VARCHAR(50),
    quantity INT,
    price_per_unit FLOAT,
    cogs FLOAT,
    total_sale FLOAT
    );

select * from sales_dat;

insert into sales_dat (
     transactions_id, 
     sale_date, 
     sale_time,
     customer_id,
     gender,
     age,
     category,
     quantity,
     price_per_unit,
     cogs,
     total_sale
     )
     select * from [SQL_Project].[dbo].[SQL - Retail Sales Analysis];

select * from sales_dat;
select count(*) from sales_dat;

-- This section focuses on dealing with null valuies in the dataset.
select * from sales_dat
where transactions_id is null
 or
 sale_date is null
 or
 sale_time is null
 or
 customer_id is null
 or
 gender is null
 or
 age is null
 or
 category is null
 or
 quantity is null
 or
 price_per_unit is null
 or
 cogs is null
 or
 total_sale is null;

select * from sales_dat;

-- Since this dataset is clean we can move on to data exploration
-- Data Exploration

-- How many customers do we have?

select count(distinct customer_id) as Number_of_Customers from sales_dat;

-- How many unique categories of products are there?

select count(distinct category) as Number_of_Categories from sales_dat;
select distinct  category from sales_dat;

-- Main Data Analysis Problems and Business Questions
select * 
from sales_dat
where sale_date = '2022-11-05';

-- Query for when category is clothing and quantity > 10 in the month of November 2022
select *
from sales_dat
where category = 'clothing'
  and
quantity > 10
  and
month(sale_date) = 11
  and
year(sale_date) = 2022
order by quantity;
-- There were no sales with quantity greater than 10 in the clothing category.

-- Query for total sales in each category
select sum(total_sale),
  category
from sales_dat
group by category;

-- Query for average age of customers who purchased items in the beauty category.
select avg(age)
from sales_dat
where category = 'beauty';

-- Query where the total sales is greater than 1000
select category,
  sale_date,
  total_sale
from sales_dat
where total_sale > 1000
order by total_sale;

-- Query for total number of transactions made by each gender in each category
select
  count(total_sale),
  category, gender
from sales_dat
group by category, gender;

-- Query to calculate the average sale for each month. Find the best selling month.
select 
  year(sale_date) as sale_year,
  month(sale_date) as sale_month,
  avg(total_sale)
from sales_dat
group by 
  month(sale_date),
  year(sale_date)
order by 1,3 desc;

-- Query to find the top 5 customers on the highest total sales
select top 5
 customer_id,
 sum(total_sale) 
from sales_dat
group by customer_id
order by sum(total_sale) desc;


-- Query for number of unique customers who purchased items from each category
select count(distinct customer_id),
  category
from sales_dat
group by category;

-- Query for each shift and number of orders. Morning, afternoon, Night.
select transactions_id, sale_date, sale_time, category, quantity, total_sale,
  case
   when sale_time < '12:00:00' then 'morning'
   when sale_time >= '12:00:00' and sale_time < '17:00:00' then 'afternoon'
   else 'evening'
   end as shift
from sales_dat
order by shift;