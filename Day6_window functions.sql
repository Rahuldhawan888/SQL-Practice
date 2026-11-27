use sql_project;
use dap37;
-- window function

select * ,row_number() over() as r_number,
rank() over() as rn,
dense_rank() over() as d_rn
from orders;

-- Display the top 7 days sales?
with top_seven_highesty as (
select * , 
row_number() over(order by date_format(order_date,"%Y-%m-%d") desc) as r_number,
rank() over (order by date_format(order_date,"%Y-%m-%d") desc) as rn ,
dense_rank() over(order by date_format(order_date,"%Y-%m-%d") desc) as d_rn
from ecommerce)
select * from top_seven_highesty where d_rn <=7;

--  find the top highest / lowest sales revenue 

with highest_lowest_revenue as (
select * , 
-- row_number() over(order by total_price desc) as r_number,
-- rank() over (order by total_price desc) as rn ,
dense_rank() over (order by total_price desc ) as d_rn
from ecommerce)
select * from highest_lowest_revenue where d_rn <=7;


--  find the top highest / lowest sales revenue each category ?

with highest_lowest_revenue as (
select * , 
dense_rank() over ( partition by category order by total_price desc ) as d_rn
from ecommerce)
select * from highest_lowest_revenue where d_rn <=7;


-- Find the top three highest revenue by each user / Product ?

select * , 
dense_rank() over ( partition by user_id order by total_price desc ) as d_rn
from ecommerce;

-- Aggregated function :-
--  sum , max , avg , min , 

-- Running sum / Running average avg by order date

with running_sum_avg as (
select *,  
sum(total_price) over ( order by total_price) running_sum ,
avg(total_price) over (order by total_price) running_average  
from ecommerce)
select user_id, product_id,category , total_price ,order_date , country ,
round(running_sum,2) as  running_sum ,round (running_average,2) as  running_average  
from running_SUM_AVG  ;

-- Running sum / Running average avg by each category and country 

with running_sum_avg as (
select *,  
sum(total_price) over (partition by category order by total_price) running_sum ,
avg(total_price) over (order by total_price) running_average  
from ecommerce)
select user_id, product_id,category , total_price ,order_date , country ,
round(running_sum,2) as  running_sum ,round (running_average,2) as  running_average  
from running_SUM_AVG  ;


-- SQL moving sum and avg 
select * ,
AVG(total_price) over (order by order_date,total_price 
ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) as running_avg,
SUM(total_price) over (order by order_date,total_price 
ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) as running_avg,
AVG(total_price) over (order by total_price rows between 2 preceding and current row)
as moving_average,
SUM(total_price) over (order by total_price rows between 2 preceding and current row)
as moving_sum
from ecommerce;






