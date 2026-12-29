--Fact1
--avg website orders per reliable dark store
with dark_store_counts as (
  select s.store_name,
  sum(case when o.order_date between '2026-08-01' and '2026-09-30' then 1 else 0 end) as p1_totals,
  sum(case when o.order_date between '2026-10-01' and '2026-11-30' then 1 else 0 end) as p2_totals,
  
  sum(case when o.order_date between '2026-08-01' and '2026-09-30' and lower(c.sign_up_channel) = 'website' 
      then 1 else 0 end) as p1_website_totals,
  sum(case when o.order_date between '2026-10-01' and '2026-11-30' and lower(c.sign_up_channel) = 'website' 
      then 1 else 0 end) as p2_website_totals
 FROM stores s
    LEFT JOIN orders o
        ON s.store_code = o.store_code
    LEFT JOIN customers c
        ON o.customer_id = c.customer_id

    WHERE s.store_type = 'Dark Store'
    GROUP BY s.store_name
)
SELECT
    COUNT(*) AS reliable_dark_stores,
    ROUND(AVG(p1_website_totals), 2) AS p1_average,
    ROUND(AVG(p2_website_totals), 2) AS p2_average
FROM dark_store_counts
WHERE p1_totals >= 20
  AND p2_totals >= 20;

--Fact 2

select case when lower(c.sign_up_channel) = 'website' then' website' else 'other registered channels' end as channel,
sum(case when o.order_date between '2026-08-01' and '2026-09-30' then 1 else 0 end) as period1,
sum(case when o.order_date between '2026-10-01' and '2026-11-30' then 1 else 0 end) as period2
from orders o
left join customers c on o.customer_id = c.customer_id
where o.store_code = '051'
group by channel

--Fact 3
select count(o.order_id) as period2_total_count,
sum(case when s.store_type = 'Dark Store' and lower(c.sign_up_channel) = 'website' then 1 else 0 end)
as period2_darkstore_website,
sum(case when s.store_type <>  'Dark Store' or 
    lower(c.sign_up_channel) <> 'website'
    or  c.sign_up_channel is null then 1 else 0 end) as outside_darkstore_website
from orders o join stores s on o.store_code = s.store_code
left join customers c on o.customer_id = c.customer_id
where o.order_date between '2026-10-01' and '2026-11-30';

--Fact4
--cancellation value lost for dark store website for period 2
select count(o.order_id) as cancellation_orders,
sum(o.order_value) as cancellation_order_value
from orders o join stores s on o.store_code = s.store_code
left join customers c on o.customer_id = c.customer_id
where o.order_date between '2026-10-01' and '2026-11-30' AND
o.status = 'cancelled' AND
lower(c.sign_up_channel) = 'website' AND
s.store_type = 'Dark Store';

--Fact5
--stores opening dates which of below reliablity
SELECT
    store_name,
    city,
    date_opened
FROM stores
WHERE store_name IN (
    'Guntur Brodipet',
    'Warangal Hanamkonda'
);

--Fact6
--avg rating for delivered orders in period 1 and period 2
SELECT
    ROUND(AVG(CASE
        WHEN order_date BETWEEN '2026-08-01' AND '2026-09-30'
        THEN rating
    END), 2) AS period1_avg_rating,

    ROUND(AVG(CASE
        WHEN order_date BETWEEN '2026-10-01' AND '2026-11-30'
        THEN rating
    END), 2) AS period2_avg_rating

FROM orders
WHERE status = 'delivered';

--Fact 7

select  count(*) from orders where status = 'cancelled' and delivery_date is not null;

