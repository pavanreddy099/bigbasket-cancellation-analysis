--finding the average:
with t as (select customer_id,sum(order_value) as total_spending
from orders where status = 'delivered' and customer_id is not null 
group by customer_id) 
select round(avg(total_spending), 2) as average_spending from t;

--count of customers who is spending more than average:
with t as (select customer_id,sum(order_value) as total_spending
from orders where status = 'delivered' and customer_id is not null 
group by customer_id) 
select count(*) from t where total_spending > (select avg(total_spending) from t);