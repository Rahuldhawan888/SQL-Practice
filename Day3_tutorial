-- load database
use dap37;
select * from youtube_DAP37;


-- Update / Delete records from the existing database tables

select * from customer;

-- update ( update / modify / edit the exiting dadabase table records.)

update customer set email ='abcemail.com' , name = 'abc' where customer_id =110;

-- Delete ( Delete the existing databse table records)
delete from customer where customer_id in(110,111);

-- Group by and aggregation function :-

select * from ecommerce_orders;
 
 
 
-- load database
use dap37;
select * from youtube_DAP37;
select * from insurance;
select * from customer;
select * from ecommerce_orders;

-- Group by and aggregation function :-

-- Aggregation function :-

-- Common MySQL Aggregate Functions:
-- Sum() , Avg(), Max(),Min(),Count()

select count(*) as total_records,
avg(total_price) as average, min(total_price) as revenue, max(total_price) as max from ecommerce_orders where user_id = 1096;

-- Group by
-- for each country , category , quantity ,  product_id , user_id , customer_segment
select category , count(*) as total_records,
avg(total_price) as average, min(total_price) as revenue,
max(total_price) as max from ecommerce_orders group by category order by revenue desc; 

-- category is my non- aggregate column
select country , count(*) as total_records, sum(total_price) as revenue ,
avg(total_price) as Average,min(order_date) , max(order_date)
from ecommerce_orders group by country  order by revenue desc;

-- Country  is my non- aggregate column
  
-- by Country , Category
select country ,category  , count(*) as total_records, sum(total_price) as revenue ,
avg(total_price) as Average, min(order_date) , max(order_date)
from ecommerce_orders group by country ,category order by revenue desc;

-- Find the top 5 Product_id  by highest revenue
select product_id, sum(total_Price) revenue , avg(total_price)
from ecommerce_orders group by product_id order by revenue desc limit 5;

-- Find the top 5 highest revenue user_id 

select user_id, sum(total_Price) revenue , avg(total_price)
from ecommerce_orders group by user_id order by revenue desc limit 5;

-- customer_segment
select customer_segment , count(*) as total_records, sum(total_price) as revenue ,
avg(total_price) as Average, min(order_date) , max(order_date)
from ecommerce_orders group by customer_segment order by revenue desc;


select * from ecommerce_orders where customer_segment='High-value';
select * from ecommerce_orders where customer_segment='mid-value';
select * from ecommerce_orders where customer_segment='low-value';


-- Find the top 5 Product by highest revenue
select product_id, sum(total_price) revenue , avg(total_price)
from ecommerce_orders group by product_id order by revenue desc limit 5;

-- Find the top 5 highest revenue user_id
select user_id , sum(total_price) as revenue , avg(total_price) 
from ecommerce_orders group by user_id order by revenue desc limit 5;


-- Where vs Having ?

-- Fetch the order detail for each category,
-- where the total number of records for each category is more than 150
select category , count(*) , sum(total_price), avg(total_price)
from ecommerce_orders group by category having count(*) >=150;

select count(*) from ecommerce_orders;

-- Where total reveneu for each country is more than 10000?

select country , count(*) as total_records, sum(total_price) as revenue ,
avg(total_price) as Average
from ecommerce_orders group by country having revenue > 10000;

-- Where total reveneu for each country is more than 10000
-- and total number of records more than 150?
select country , count(*) as total_records , sum(total_price) as revenue , 
avg(total_price) as average from ecommerce_ordets group by country 
having revenue >10000 and count(*) > 150;

-- find the Latest / Oldest order details for each user but total number of
-- order must be greater than 5 ?

select user_id , max(order_date) as Latest , min(order_date) as Oldest,count(*)
,avg(total_price) , sum(total_price) , count(distinct country) ,
count(distinct category)
from ecommerce_orders group by user_id having count(*) in(5,8,10);

-- Duplicated Value :-

select user_id,count(*),avg(total_price) , sum(total_price) , count(distinct country) ,
count(distinct category)
from ecommerce_orders
where order_date between '2025-01-01' and '2025-03-31'
group by user_id
having count(*) >1;

# select from => join => where => group by => having => select => alter => order by => limit => offset
 
select * from ecommerce_orders;

-- find the total revenue , average of revenue by each category of india but total number of order must be greater than 50 ? 
select category , count(*) , sum(total_price) as total_revanue , avg(total_price) as average_revanue
from ecommerce_orders where country = "india" group by category having count(*)>50;

-- Display countries where total sales are greater than the average sales of all countries.
select country , count(*) as average from ecommerce_orders group by country having count(*)> avg (total_price);

-- Display customer segments with more than 50 customers.
select customer_segment , count(*)  , max(order_date)
from ecommerce_orders 
group by customer_segment  
having count(*) > 50; 

-- Find customers who have not purchased in the last 90 days.
-- Find products having price greater than 1000.
select product_id , count(total_price) , max(total_price) as total , avg(total_price) as average 
from ecommerce_orders 
group by product_id 
having count(total_price) < 1000;

-- Find all products revenue , average , lastest & oldest product purchased but total revenue must be more than 4500.
select product_id , sum(total_price) as revenue , avg(total_price) as average , min(order_date) as leatest,max(order_date) 
from ecommerce_orders 
group by  product_id 
having revenue>4500;

-- Find top 10 expensive orders.
select * 
from  ecommerce_orders 
order by total_price desc;

-- Find orders & total number of orders where quantity is greater than 5.
select count(*) 
from  ecommerce_orders
 where qty > 5;

-- Find orders from USA or Canada.
select order_id ,country 
from ecommerce_orders 
where country in ('USA' and 'Canada');

-- Find orders where total price is between 500 and 2000.
Select * 
from ecommerce_orders 
where total_price
between '500' and '2000';

Select * from netflix;

-- Count how many shows are available in each country.
select country, count(*) as total_show
from netflix
group by country;

-- Count total number of shows by type (Movie / TV Show).
select type, count(*) as total_show
from netflix 
group by type;

-- Find number of shows released in each release_year.
select release_year, count(release_year)
from netflix 
group by release_year
order by release_year ;

-- Count how many shows exist for each rating.
select rating, count(*) as total_show 
from netflix 
group by rating 
order by total_show  desc;

-- Find total number of shows added on each date_added.
SELECT date_added, COUNT(*) AS total_shows
FROM netflix
GROUP BY date_added
ORDER BY date_added;

-- Intermediate GROUP BY Questions
-- Count number of shows for each country and type combination.
Select country ,type,count(*) as totle_show
from netflix
group by country,type
order by country,type;

-- Find how many shows each director has created.
select director, count(*) as total_shows
from netflix
WHERE director IS NOT NULL
group by director
ORDER BY total_shows DESC;

-- Count shows grouped by listed_in (genre/category).
select type, count(*) as total_shows 
from netflix
group by type 
order by total_shows;

-- Find number of shows released per year and rating.
select release_year, rating , count(*) as total_show 
from netflix
group by release_year, rating
order by release_year desc ,  total_show desc;

-- Count how many shows are available per country, only for Movies.
select country, count(*) as total_movies
from netflix
where type = 'movie'
group by country
order by total_movies desc;

-- Advanced GROUP BY Questions
-- Find the country with the highest number of shows.
select country, count(*) as total_shows 
from netflix
where country is not null 
group by country
order by total_shows desc
limit 1;

-- Find the top 5 directors with the most shows.
select director, count(*) as total_shows 
from netflix
where director is not null 
group by director
order by total_shows desc
limit 5;

-- Count number of shows per release_year, but only include years with more than 10 shows (use HAVING).
select release_year , count(*) as total_shows 
from netflix
group by release_year
HAVING COUNT(*) > 10
ORDER BY total_shows DESC;

-- Find average duration of shows for each type.
SELECT type, AVG(duration) AS avg_duration
FROM netflix
WHERE duration IS NOT NULL
GROUP BY type;

-- Count shows per country, sorted by highest to lowest count.
select country , count(*) as total_shows
from netflix
where country IS NOT NULL
group by country
order by  total_shows desc;

select * from  ecommerce; 
-- Display categories sorted by number of orders from highest to lowest.
select category, count(*) as total_orders 
from ecommerce
group by category 
order by total_orders desc;

-- Display countries sorted by total revenue from highest to lowest.
 Select country, sum(total_price) as total_revenue 
 from ecommerce 
 group by country 
 order by total_revenue desc;

-- Display categories sorted by average order value from lowest to highest.
select category,avg(total_price) as avg_orders 
from ecommerce
group by category 
order by avg_orders asc;

-- Display the 10 most expensive orders.
SELECT order_id, category, price
FROM ecommerce
ORDER BY price DESC
LIMIT 10;

-- Display the 10 orders with the highest total price.
SELECT order_id, category, price
FROM ecommerce
ORDER BY price DESC
LIMIT 10;

-- Display customer segments sorted by total revenue descending.
select customer_segment, sum(total_price) as total_revenue 
from ecommerce 
group by customer_segment
order by total_revenue desc;

-- Find the top 3 categories by total revenue.
select category , sum(total_price) as total_revenue 
from ecommerce 
group by category 
order by total_revenue desc 
limit 3;

-- Find the top 5 countries by number of orders.
select country , count(*) as total_orders 
from ecommerce 
group by country 
order by total_orders desc
limit 5;

-- Find the category with the highest average order value.
select category , avg(total_price) as avg_orders
from ecommerce 
group by category 
order by avg_orders desc
limit 1;

-- Find the country with the highest total revenue.
select country , sum(total_price) as total_revenue 
from ecommerce 
group by country 
order by total_revenue desc
limit 1;

-- Find the customer segment with the highest average order value.
select customer_segment , avg(total_price) as avg_orders 
from ecommerce 
group by customer_segment
order by avg_orders desc 
limit 1;

-- Find countries having more than 300 orders, and display their total revenue from highest to lowest.
 

-- Find the top 5 products by total quantity sold.
select  product_id, sum(qty) as total_qty 
from ecommerce 
group by product_id
order by total_qty desc
limit 5;

-- Find each category's total revenue and average order value, sorted by total revenue descending.
select category , sum(total_price) as total_revenue , avg(total_price) as avg_revenue
from ecommerce
group by category
order by total_revenue desc;



-- Find each country’s order count, total revenue, and average order value, but only include countries with more than 100 orders.
-- Find the highest-revenue category in each country.
-- Find users whose total spending is greater than the overall average order value.
-- Find the top 5 users based on total spending.
-- Find the category with the highest total quantity sold.
-- Find the customer segment that generated the most revenue.
-- Find the month-wise total revenue.
-- Find the year-wise total revenue.
-- Find the year-wise number of orders, but only show years having more than 1,000 orders.
-- Find the country and category combination having the highest revenue.
-- Find the average order value for each customer segment and country.


use dap37;
select * from youtube_DAP37;
select * from insurance;
select * from customer_info1;
select * from ecommerce_orders;
select * from netflix;

-- DATA CLEANING PART 
-- Date/ Time function 
select current_timestamp(),now(),
current_date(),
curdate(),
current_time(),
curtime(),
year(now()),
month(now()),
day(now()),
hour(now()),
minute(current_time()),
second(curtime());

-- Invalid 
select '10-8-2026',year('10-8-2026');

-- str_to_date , date_format
select '10-8-2026' ,str_to_date('10-8-2026','%d-%m-%y');

select * from train;
select `order date` , str_to_date(`order date`,"%d/%m/%Y"),`ship date`, str_to_date(`ship date`,"%d/%m/%Y")
from train;
update train set `order date` = str_to_date(`order date`,"%d/%m/%Y");

-- Date format

select * , date_format(order_date,"%Y %M %W %D") 
from ecommerce_orders;

select * , date_format(order_date,"%Y %M %W %D %h-%i-%s %p") 
from ecommerce_orders;

-- Extract year, month, day, quarter 
select (order_date) , date_format(order_date,"%Y %M %W %D %h-%i-%s %p"),year(order_date) , month(order_date) , day(order_date) , quarter(order_date)
from ecommerce_orders;

 -- fetch order details for the year 2024 ?
 select * 
 from ecommerce_orders 
 where order_date = '2024';
-- by like 
 select * 
 from ecommerce_orders where order_date 
 like '%2024%';
 -- between 
 select * 
 from ecommerce_orders 
 where order_date
 between '2024-01-01' and '2024-12-31';

 select * 
 from ecommerce_orders 
 where year(order_date) = '2024';
 
 -- find the revenue , average of revenue by each year?
 select year(order_date) as yearly, sum(total_price) as revenue, avg(total_price) as average 
 from ecommerce_orders 
 group by year (order_date);
 
 -- find the revenue , average of revenue by each month?
 select date_format(order_date,'%y,%m') as monthly, sum(total_price) as revenue, avg(total_price) as average 
 from ecommerce_orders 
 group by monthly order by monthly;
 
 -- find the order details for first & third quarter ?
 select yearly(order_date) 
 from ecommerce_orders 
 where yearly(order_date) in ('01','3') 
 group by date_format(order_date,'%Y-%m' )
 order by yearly;


-- Datediff
select datediff(curdate(),'2006-06-8')/365*12;

select 26 * 12; 

-- Find customers who have not purchased in the last 90 days
select MAX(order_date) AS Recency,
count(order_id) AS Frequency,
sum(total_price) AS Monetary,
avg(total_price) AS average 
from ecommerce_orders 
group by user_id
having datediff(curdate(),max(order_date)) >=90;







