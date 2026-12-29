select count(*) from customers
 where customer_id not in (select customer_id from orders where customer_id is not null);
--2nd method 
select c.customer_id from customers c where not exists
 (select 1 from orders o where o.customer_id = c.customer_id);