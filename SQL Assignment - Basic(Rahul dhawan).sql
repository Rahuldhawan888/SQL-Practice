

-- BASIC ASSIGNMENT --

create database if not exists RetailDB_1;

use RetailDB_1;

create table if not exists Customers(
customer_id int  primary key auto_increment,
name varchar(30),
email varchar(30) unique,
city varchar (30),
signup_date date);

insert into customers
(customer_id, name, email, city, signup_date)
values
(1, 'Rohit Kumar', 'rohit.kumar@gmail.com', 'Delhi', '2024-01-15'),
(2, 'Sneha Sharma', 'sneha.sharma@yahoo.com', 'Mumbai', '2024-02-20'),
(3, 'Amit Patel', 'amit.patel@gmail.com', 'Ahmedabad', '2024-03-05'),
(4, 'Priya Reddy', 'priya.reddy@gmail.com', 'Hyderabad', '2024-03-22'),
(5, 'Karan Singh', 'karan.singh@outlook.com', 'Chennai', '2024-04-10'),
(6, 'Neha Verma', 'neha.verma@gmail.com', 'Pune', '2024-05-08'),
(7, 'Arjun Mehta', 'arjun.mehta@gmail.com', 'Jaipur', '2024-05-15'),
(8, 'Ananya Iyer', 'ananya.iyer@gmail.com', 'Bengaluru', '2024-06-02'),
(9, 'Vikram Das', 'vikram.das@gmail.com', 'Kolkata', '2024-06-20'),
(10, 'Meera Nair', 'meera.nair@gmail.com', 'Kochi', '2024-07-01');

select * from customers ;

create table  Products ( 
product_id int auto_increment primary key , 
product_name VARCHAR(50), 
category VARCHAR(50), 
price DECIMAL(10,2) 
);

describe products ;

insert into products
(product_id, product_name, category, price)
values
(1, 'iPhone 15', 'Electronics', 79999.00),
(2, 'Samsung Galaxy S24', 'Electronics', 74999.00),
(3, 'Noise Smartwatch', 'Wearables', 4999.00),
(4, 'Boat Earbuds', 'Wearables', 2499.00),
(5, 'Kurta Set', 'Fashion', 1999.00),
(6, 'Running Shoes', 'Fashion', 2999.00),
(7, 'Prestige Mixer Grinder', 'Home Appliances', 6499.00),
(8, 'Tata Tea 1kg Pack', 'Groceries', 499.00),
(9, 'Amul Butter 500g', 'Groceries', 285.00),
(10, 'Sony Bravia 55" TV', 'Electronics', 59999.00);

select * from products;

create table if not exists orders (
order_id   int primary key auto_increment ,
customer_id int,
product_id int ,
order_date date ,
quantity int ,
total_amount decimal(10,2) ,
payment_mode varchar(50) ,
foreign key (customer_id) references Customers(customer_id), 
foreign key (product_id) references Products(product_id) );

insert into Orders 
(order_id, customer_id, product_id, order_date, quantity, total_amount, payment_mode)
values 
(1, 1, 1, '2024-07-10', 1, 79999.00, 'UPI'),
(2, 2, 2, '2024-07-15', 1, 74999.00, 'Credit Card'),
(3, 3, 3, '2024-07-20', 1, 4999.00, 'Net Banking'),
(4, 4, 6, '2024-07-22', 2, 5998.00, 'Debit Card'),
(5, 5, 5, '2024-08-01', 1, 1999.00, 'UPI'),
(6, 6, 7, '2024-08-03', 1, 6499.00, 'Credit Card'),
(7, 8, 10, '2024-08-05', 1, 59999.00, 'Debit Card'),
(8, 9, 8, '2024-08-10', 3, 1497.00, 'UPI');

select * from orders;

-- Assignment questions --

-- 1. Fetch all customers from the database
select * from customers;

-- 2. Show only customer names and their cities
select name , city 
from customers;

-- 3. Find customers who live in Mumbai
select *
from customers 
where city = "Mumbai";


-- 4. Get all orders placed after 1st August 2024
select *
from orders
where order_date > '2024-08-01';

-- 5. List all products priced greater than ₹5000
select *
from products
where price > 5000;

-- 6. Count how many customers exist in the system
select count(*) as total_customers
from customers;

-- 7. Change Rohit Kumar's city to Hyderabad
select * 
from customers ;
update customers 
set city = 'Hyderabad' 
where customer_id=1;

-- 8. Delete an order with ID = 5
delete 
from orders 
where order_id = 5;

-- 9. Display product names, original prices, and prices increased by 10%
select product_name, price as orginal_price,round(price * 1.10,2) as increased_price 
from products;

-- 10. Show unique cities where customers live
select distinct city 
from customers;

-- 11. Get the first 3 customers who signed up
select *
from customers
order by signup_date asc
limit 3;

-- 12. Skip the first 2 customers and fetch the next 3
select *
from customers 
order by customer_id 
limit 3 offset 2;

-- 13. Find products priced between ₹2000 and ₹6000
select *
from products
where price between 2000 and 6000;

-- 14. Find customers from Mumbai OR Chennai
select *
from customers 
where city = "Mumbai" or city = "Chennai";

-- 15. find customers who are not from delhi
select *
from customers
where city <> 'delhi';

-- 16. find orders that are not paid by upi
select *
from orders
where payment_mode <> 'upi';

-- 17. get the average order amount
select avg(total_amount) as average_order_amount
from orders;

-- 18. show the highest order amount
select max(total_amount) as highest_order_amount
from orders;

-- 19. show the lowest product price
select min(price) as lowest_product_price
from products;

-- 20. find the total money spent across all orders
select sum(total_amount) as total_money_spent
from orders;