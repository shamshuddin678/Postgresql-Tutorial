select * from customers;

select customer_name from customers
where customer_id in (select customer_id from orders where amount > 500);