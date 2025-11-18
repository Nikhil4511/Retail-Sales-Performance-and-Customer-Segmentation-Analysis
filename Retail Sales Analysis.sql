use practice;
select * from practice.`retail sales`;

select 
	count(*) 
from practice.`retail sales`;

select * from practice.`retail sales`
where transactions_id is null;

ALTER TABLE practice.`retail sales` 
CHANGE ï»¿transactions_id transactions_id int(50);

select * from practice.`retail sales`
where sale_date is null;

select * from practice.`retail sales`
where sale_time is null;

select * from practice.`retail sales`
where customer_id is null;

select * from practice.`retail sales`
where gender is null;

select * from practice.`retail sales`
where age is null;

select * from practice.`retail sales`
where category is null;

select * from practice.`retail sales`
where quantiy is null;

select * from practice.`retail sales`
where price_per_unit is null;

select * from practice.`retail sales`
where cogs is null;

select * from practice.`retail sales`
where total_sale is null;

-- Data Exploration
-- How many sales we have

select count(*) as total_sale from practice.`retail sales`;

-- how many unique customer we have 
select count(distinct customer_id) as total_sale from practice.`retail sales`;
select distinct customer_id from practice.`retail sales`;

-- how many category we have
select count(distinct category) as total_sale from practice.`retail sales`;
select distinct category from practice.`retail sales`;

-- Data Analysis key problem 

-- Q.1 Write a sql query all columns for sales made on 2022-11-05
select * from practice.`retail sales`
where sale_date = '2022-11-05';

-- Q.2 write a sql query to retrieve all transaction where the category clothing and the quantity sold is more than 10 in the month of nov-2022
select
	category,
    sum(quantiy)
from practice.`retail sales`
where category = 'Clothing'
group by 1;


-- Q3 To calculate the total sales (total_sale) for each category.
select
	category,
    sum(total_sale) as net_sale
from practice.`retail sales`
group by 1;

-- Q4 To find the average age of customer who purchased items from the beauty category.
select avg(age) as avg_age
	from practice.`retail sales`
    where category = 'Beauty';
    
-- Q5 To find the all transactions where the total_sale is grater than 1000
select * from practice.`retail sales`
where total_sale > 1000;
	
-- Q6 To find the total number of transaction where (transaction_id) made by each gender in each category
select
	category,
    gender,
    count(*) as total_trans
from practice.`retail sales`
group
	by
category,
gender;

-- Q7 To calculate the average sale for each month. find out best selling month in each year
select
	year(sale_date),
	month(sale_date),
    avg(total_sale) as avg_sale,
	sum(total_sale)
from practice.`retail sales`
group by 1,2
order by 1,2;

-- Q8 To find the top 5 customer based on the highest total sales
select
	customer_id,
    sum(total_sale) as total_sales
from practice.`retail sales`
group by 1
order by 2 desc;

-- Q9 To find the number of unique customer who purchased items from each category.
select
	category,
    count(distinct customer_id) as cnt_unique_cs
from practice.`retail sales`
group by category;

-- Q10 To create each shift and number of order (Example Morning <=12, Afternoon Between 12 & 17, Evening
select *,
	case
		when extract(hour from sale_time) < 12 then 'Morning'
        when extract(hour from sale_time) between 12 and 17 then 'Afternoon'
        else 'Evening'
	end as shift
from practice.`retail sales`

-- End of Project 
