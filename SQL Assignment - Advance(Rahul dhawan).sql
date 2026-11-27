create database RetailDB_3;

use RetailDB_3;

-- 1. Customers

CREATE TABLE Customers ( customer_id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(100),
email VARCHAR (100),
city VARCHAR(50),
signup_date DATE
);

INSERT INTO customers
(customer_id, name, email, city, signup_date)
VALUES
(1, 'Rohit Kumar', 'rohit.kumar@gmail.com', 'Delhi', '2024-01-15'),
(2, 'Sneha Sharma', 'sneha. sharma@yahoo.com', 'Mumbai', '2024-02-20'),
(3, 'Amit Patel', 'amit.patel@gmail.com', 'Ahmedabad', '2024-03-05'),
(4, 'Priya Reddy', 'priya.reddy@gmail.com', 'Hyderabad', '2024-03-22'), 
(5, 'Karan Singh', 'karan.singh@outlook.com', 'Chennai', '2024-04-10'), 
(6, 'Neha Verma', 'neha.verma@gmail.com', 'Pune', '2024-05-08');

-- 2. Suppliers

CREATE TABLE Suppliers (
 supplier_id INT AUTO_INCREMENT PRIMARY KEY, 
 supplier_name VARCHAR(100), 
 contact_email VARCHAR(100), 
 city VARCHAR(50)
);

INSERT INTO suppliers 
(supplier_id, supplier_name, contact_email, city)
VALUES
(1, 'Reliance Digital', 'contact@reliancedigital.in', 'Mumbai'), 
(2, 'Croma Electronics', 'support@croma.com',
'Bengaluru'),
(3, 'Big Bazaar Online', 'sales@bigbazaar.com', 'Delhi'), 
(4, 'DMart Suppliers', 'dmart@dmart.in',
'Pune') ;

-- 3. Shippers

CREATE TABLE Shippers (
shipper_id INT AUTO_INCREMENT PRIMARY KEY,
shipper_name VARCHAR(100),
contact VARCHAR(100)
);
INSERT INTO shippers
(shipper_id, shipper_name, contact)
VALUES
(1, 'Blue Dart', 'contact@bluedart.com'),
(2, 'DTDC', 'support@dtdc.com'),
(3, 'Delhivery', 'help@delhivery.com'),
(4, 'Ecom Express', 'info@ecomexpress.in'),
(5, 'XpressBees', 'care@xpressbees.com');


-- 4. Payment Methods

CREATE TABLE Payment_Methods (
payment_id INT AUTO_INCREMENT PRIMARY KEY,
payment_type VARCHAR(50)
);

INSERT INTO payment_methods
(payment_id, payment_type)
VALUES
(1,  'UPI'),
(2,  'Credit Card'),
(3, 'Net Banking'),
(4, 'Debit Card'),
(5,  'UPI'),
(6,  'Credit Card'),
(7, 'UPI'),
(8,  'Debit Card'),
(9,  'UPI'),
(10, 'Net Banking'),
(11,  'Credit Card'),
(12,  'UPI'),
(13,  'Cash'),
(14, 'UPI'),
(15, 'Net Banking');

 -- 5. Products
 
CREATE TABLE Products (
product_id INT AUTO_INCREMENT PRIMARY KEY,
product_name VARCHAR(100),
category VARCHAR(50),
price DECIMAL(10,2),
stock_qty INT,
supplier_id INT,
FOREIGN KEY (supplier_id) REFERENCES Suppliers(supplier_id) ON DELETE CASCADE
        ON UPDATE CASCADE
);

INSERT INTO products
(product_id, product_name, category, price, stock_qty, supplier_id)
VALUES
(1, 'iPhone 15', 'Electronics', 79999.00, 25, 1),
(2, 'Samsung Galaxy S24', 'Electronics', 74999.00, 30, 2),
(3, 'Noise Smartwatch', 'Wearables', 4999.00, 100, 2),
(4, 'Boat Earbuds', 'Wearables', 2499.00, 150, 3),
(5, 'Kurta Set', 'Fashion', 1999.00, 200, 3),
(6, 'Running Shoes', 'Fashion', 2999.00, 180, 3),
(7, 'Prestige Mixer Grinder', 'Home Appliances', 6499.00, 75, 4),
(8, 'Tata Tea 1kg Pack', 'Groceries', 499.00, 300, 4),
(9, 'Amul Butter 500g', 'Groceries', 285.00, 400, 4),
(10, 'Sony Bravia 55" TV', 'Electronics', 59999.00, 20, 1),
(11, 'Lenovo Laptop', 'Electronics', 55999.00, 40, 1),
(12, 'Philips Trimmer', 'Personal Care', 1499.00, 120, 2);


-- 6. Orders (normalized, no total_amount column)

CREATE TABLE Orders (
order_id INT AUTO_INCREMENT PRIMARY KEY,
customer_id INT,
order_date DATE,
payment_id INT,
shipper_id INT,
total_amount DECIMAL(10,2),
FOREIGN KEY (customer_id) REFERENCES Customers(customer_id) ON DELETE CASCADE
        ON UPDATE CASCADE ,
-- FOREIGN KEY (payment_id) REFERENCES Payment_Methods(payment_id) ON DELETE CASCADE
       --  ON UPDATE CASCADE,
FOREIGN KEY (shipper_id) REFERENCES Shippers(shipper_id) ON DELETE CASCADE
        ON UPDATE CASCADE
);

INSERT INTO orders
(order_id, customer_id, order_date, total_amount,payment_id,shipper_id )
VALUES
(1, 1, '2024-07-10', 82498.00, 1,1),
(2, 2, '2024-07-15', 74999.00, 2 ,3),
(3, 3, '2024-07-20', 5498.00, 3,5),
(4, 4, '2024-07-22', 5998.00, 4,2),
(5, 5, '2024-08-01', 1999.00, 5,4),
(6, 6, '2024-08-03', 6499.00, 6,3),
(7, 1, '2024-08-05', 1499.00, 7,5),
(8, 2, '2024-08-07', 59999.00, 8,3),
(9, 3, '2024-08-10', 1497.00, 9,5),
(10, 4, '2024-08-12', 55999.00, 10,1),
(11, 5, '2024-08-15', 2999.00, 11,2),
(12, 6, '2024-08-18', 285.00, 12,3),
(13, 1, '2024-08-20', 499.00, 13,5),
(14, 2, '2024-08-22', 1999.00, 14,4),
(15, 3, '2024-08-25', 55999.00, 15,1);

-- 7. Order_Items

CREATE TABLE Order_Items (
order_item_id INT AUTO_INCREMENT PRIMARY KEY,
order_id INT,
product_id INT,
quantity INT,
price_each DECIMAL(10,2) ,
FOREIGN KEY (order_id) REFERENCES Orders(order_id) ON DELETE CASCADE
        ON UPDATE CASCADE,
FOREIGN KEY (product_id) REFERENCES Products(product_id) ON DELETE CASCADE
        ON UPDATE CASCADE);
INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, price_each)
VALUES
(1, 1, 1, 1, 79999.00),
(2, 1, 4, 1, 2499.00),
(3, 2, 2, 1, 74999.00),
(4, 3, 3, 1, 4999.00),
(5, 3, 6, 1, 2999.00),
(6, 4, 5, 3, 1999.00),
(7, 5, 7, 1, 6499.00),
(8, 6, 12, 1, 1499.00),
(9, 7, 9, 2, 285.00),
(10, 8, 10, 1, 59999.00),
(11, 9, 8, 3, 499.00),
(12, 10, 11, 1, 55999.00),
(13, 11, 6, 1, 2999.00),
(14, 12, 9, 1, 285.00),
(15, 13, 8, 1, 499.00),
(16, 14, 5, 1, 1999.00),
(17, 15, 11, 1, 55999.00);


select *  from customers;
select *  from orders;
select *  from order_items;
select *  from shippers;
select *  from suppliers;
select *  from products;
select *  from payment_methods;


-- 1. Find the total revenue collected by each shipper.
select sum(oi.quantity * oi.price_each) as total_revenue,
o.shipper_id from  orders as o
join order_items as oi
on o.order_id = oi.order_id
group by  shipper_id;

-- 2. Show the top 5 highest-spending customers along with their total payments.
select sum(oi.quantity * oi.price_each) as total_payments,
o.customer_id from  orders as o
join order_items as oi
on o.order_id = oi.order_id
group by  customer_id
limit 5;

-- 3. Find product categories where the average selling price is greater than 8000.
select category,  avg(price) as avg_price from products
group by category having avg(price) > 8000;

-- 4. Show the total number of orders placed per city, sorted by highest to lowest.
select c.city , sum(oi.quantity) as total_orders from customers as c
join orders as o on o.customer_id = c.customer_id
join order_items as oi on o.order_id = oi.order_id
group by city
order by total_orders desc;

-- 5. Find suppliers who supply more than 1 product category.
select s.supplier_id from suppliers as s
left join products as p
on p.supplier_id  = s.supplier_id
group by s.supplier_id
having count(p.supplier_id) > 1;

-- 6. Show each order along with the number of items it contains.
select o.order_id , count(quantity) from orders as o
join order_items as oi
on oi.order_id = o.order_id
group by o.order_id;

-- 7. Find customers who have spent more than the average spending of all customers.
-- with CTE as (
-- select c.customer_id , sum(quantity * price_each) as total_spending from customers as c
-- join orders as o on c.customer_id = o.customer_id
-- join order_items as oi on oi.order_id = o.order_id
-- group by c.customer_id)
-- select * from CTE where customer_id > (select avg(quantity * price_each) from order_items);

with CTE as (
select c.customer_id , sum(quantity * price_each) as total_spending   from customers as c
join orders as o on c.customer_id = o.customer_id
join order_items as oi on oi.order_id = o.order_id
group by c.customer_id)
select * from CTE where total_spending > (select avg(quantity * price_each) from order_items) ;

-- 8. List all products whose price is higher than the average product price in their category.
with CTE AS (
select *,
avg(price) over(partition by category order by price) as avg_price
 from products)
 select * from CTE where price > avg_price
 ;

-- 9. Show customers who placed at least one order with total_amount greater than 50,000.
with CTE as (
select c.customer_id , sum(quantity * price_each) as total_amount from customers as c
join orders as o on c.customer_id = o.customer_id
join order_items as oi on oi.order_id = o.order_id
group by c.customer_id)
select * from CTE where total_amount > 50000;

-- 10. Find customers who placed more orders than the average number of orders per customer.
with CTE As (
select c.customer_id , sum(quantity) as total_quantity from customers as c
join orders as o on c.customer_id = o.customer_id
join order_items as oi on oi.order_id = o.order_id
group by c.customer_id)
select * from CTE where total_quantity > (select avg(quantity) from order_items);

-- 11. Find the most expensive product(s) in the catalog.
select * from products order by  price desc limit 1 ;

-- 12. Rank customers based on their total spending.
select c.customer_id , sum(quantity * price_each) as total_spending ,
dense_rank() over(order by sum(quantity * price_each) desc) as Ranking
from customers as c
join orders as o on c.customer_id = o.customer_id
join order_items as oi on oi.order_id = o.order_id
group by c.customer_id;

-- 13. Find cumulative sales amount by order date.
select o.order_id , sum(quantity * price_each) as total_sales , o.order_date from orders as o
join order_items as oi on oi.order_id = o.order_id
group by o.order_id , o.order_date;

-- 14. Get each customer’s order count and show their percentage contribution.
select c.customer_id , sum(quantity*price_each) as total ,
round(sum(quantity*price_each)/(select sum(quantity*price_each) from order_items) * 100) as contribution
 from customers as c
join orders as o on c.customer_id = o.customer_id
join order_items as oi on oi.order_id = o.order_id
group by c.customer_id;

-- 15. Show the most recent order per customer.
select c.customer_id , sum(quantity * price_each) as total_amount, o.order_date
 from customers as c
join orders as o on c.customer_id = o.customer_id
join order_items as oi on oi.order_id = o.order_id
group by c.customer_id ,  o.order_date
order by  o.order_date desc limit 1;

-- 16. List each product with its sales quantity and rank products within each category by total sales.
select p.product_id , sum(quantity) , sum(quantity * price_each) as total_sales ,
dense_rank() over( partition by category order by sum(quantity * price_each) desc) as ranking
from products as p
join order_items as oi
on oi.product_id = p.product_id
group by p.product_id ;

-- 17. Categorize products as ‘High’, ‘Medium’, or ‘Low’ price using CASE.
select product_id , product_name ,price ,
case when price < 5000 then 'low'
     when price between 5000 and 50000 then 'medium'
     else 'high'
     end as status
 from products;

-- 18. Use a CTE to find top 3 customers by spending.
with CTE AS (
select customer_id , sum(total_amount) as total from orders
group by customer_id
order by total desc limit 3)
select * from CTE;

-- 19. Use a CTE with CASE to classify customers by loyalty (based on number of orders).
with CTE as (
select customer_id , sum(total_amount) as total,
case when sum(total_amount) < 5000 then 'low'
     when sum(total_amount) between 5000 and 50000 then 'medium'
     else 'high'
     end as Loyality
     from orders
     group by customer_id)
 select * from  CTE;

 -- with CTE as (
--  select o.customer_id , s.total_spending ,
--  case when s.total_spending < 5000 then 'low'
--  when s.total_spending between 5000 and 50000 then 'medium'
--  else 'high'
--  end as Loyality
--  from orders as o cross join (select sum(total_amount) as total_spending
--  FROM orders) as s
-- group by customer_id , s.total_spending)
-- select * from CTE;

-- 20. Find monthly revenue growth percentage compared to the previous month.
with CTE as (
select date_format(order_date , '%Y-%m') as  month,
sum(quantity * price_each) as revenue
from  orders as o
join order_items as oi
on oi.order_id = o.order_id
group by  month),
  CTE2 as(
 select month , revenue ,
lag(revenue) over(order by month) as previous_month_revenue
from CTE)
select month , revenue , previous_month_revenue,
ROUND((revenue - previous_month_revenue) / previous_month_revenue * 100,2 )AS growth_percentage
from CTE2 ;


-- 21. Find top 2 customers per city based on total spending.
select city from customers as c join orders as o
on c.customer_id = o.customer_id
order by total_amount desc
limit 2;

-- 22. Find top 3 cities with highest sales revenue including shipper name.
select city , sum(total_amount) , shipper_name from customers as c join orders as o
on c.customer_id = o.customer_id
join shippers as s on o.shipper_id = s.shipper_id
group by  city ,  shipper_name
order by sum(total_amount) desc
limit 3;

-- 23. List all orders with customer name, product name, supplier, and shipper.
SELECT o.order_id, c.name AS customer_name, p.product_name, s.supplier_name, sh.shipper_name
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
JOIN products p
ON oi.product_id = p.product_id
JOIN suppliers s
ON p.supplier_id = s.supplier_id
JOIN shippers sh
ON o.shipper_id = sh.shipper_id
ORDER BY o.order_id;

-- 24. Show total sales per supplier along with average order value.
SELECT s.supplier_name,
SUM(oi.quantity * oi.price_each) AS total_sales,
AVG(oi.quantity * oi.price_each) AS average_order_value
FROM suppliers s
JOIN products p
ON s.supplier_id = p.supplier_id
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY s.supplier_id, s.supplier_name
ORDER BY total_sales DESC;

-- 25. Show product categories that contributed more than 30% of total sales revenue.
SELECT p.category,
SUM(oi.quantity * oi.price_each) AS category_sales,
ROUND(SUM(oi.quantity * oi.price_each) * 100.0 / (SELECT SUM(quantity * price_each)
FROM order_items),2) AS sales_percentage
FROM products p
JOIN order_items  as oi
ON p.product_id = oi.product_id
GROUP BY p.category
HAVING category_sales > 0.30 *
( SELECT SUM(quantity * price_each)
FROM order_items)
ORDER BY category_sales DESC;






	