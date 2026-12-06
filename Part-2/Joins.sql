-- use the distinct for specific column name.
select DISTINCT age from users ORDER BY age desc;

--  Joins
-- table1 customers : stores customer information.
create table customers(
    customer_id serial primary key,
    customer_name varchar(100) not null,
    city varchar(100) not null
);

-- table1 orders : stores customer orders
create table orders(
    order_id serial primary key,
    customer_id integer references customers(customer_id),
    order_date date not null,
    amount numeric(10,2) not null -- Here 10 = maximum no of digits can , 2 = No of digits after decimal point
);

-- check table structure
select column_name,data_type,is_nullable,column_default
from information_schema.columns where table_name = 'orders';

-- realtionship is one customer can order many orders : customers.customer_id = orders.customer_id

-- insertions
insert into customers (customer_name, city)
values
('Raju', 'Guntur'),
('Harry', 'Hyderabad'),
('Proxy', 'Vijayawada'),
('Shamshu', 'Guntur');

insert into orders (customer_id, order_date, amount)
values
(1, '2026-12-01', 1500.00),
(1, '2026-12-03', 800.00),
(2, '2026-12-04', 2200.00),
(null, '2026-12-05', 500.00);

select * from orders;

-- types of joins
-- 1. Inner join : Returns only the records that match in both tables
select c.customer_name,o.order_id,o.amount from customers as c
inner join orders as o on c.customer_id = o.customer_id;

-- 2. Left join (Left outer join) : Returns all records from left table and matching records with right table (all left will appear with missing the right orders values are null)
select c.customer_name,o.order_id,o.amount from customers as c
left join orders as o on c.customer_id = o.customer_id;

-- 3. Right join (Right outer join) : Returns all record from right table and matching records with left atble (all right will appear with missing the left customers values are null)
select c.customer_name,o.order_id,o.amount from customers as c
right join orders as o on c.customer_id = o.customer_id;

-- 4. Full outer join : Returns all records form both tables wherther matching or not
select c.customer_id,o.order_id,o.amount from customers as c
full outer join orders as o on c.customer_id = o.customer_id;

-- 5. Cross join: Returns every possible combinations of rows both tables -> 4 customers x 4 orders = 16 rows
select c.customer_name,o.order_id,o.amount from customers as c
cross join orders as o;

-- 6. Self join : Join a table with itself -> case : when you want to compare records in that table.
select c1.customer_name as customer_one,c2.customer_name as customer_two,c1.city from customers as c1
inner join customers as c2 on c1.city = c2.city and c1.customer_id < c2.customer_id;

select * from customers;