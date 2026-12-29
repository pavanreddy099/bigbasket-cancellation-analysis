with company_rate as (
  select round(100.0 * sum(case when status = 'cancelled' then 1 else 0 end)/count(*),1) as company_cancellation_rate
  from orders where order_date between '2026-10-01' and '2026-11-30'),
store_rates as (
  select s.store_name,count(o.order_id) as total_orders,
  sum(case when o.order_date between '2026-08-01' and '2026-09-30' then 1 else 0 end) as p1_totals,
  sum(case when o.order_date between '2026-10-01' and '2026-11-30' then 1 else 0 end) as p2_totals,
  SUM(CASE
    WHEN o.order_date BETWEEN '2026-10-01' AND '2026-11-30'
     AND o.status = 'cancelled'
    THEN 1 ELSE 0
END) AS p2_cancelled,
round(100.0 * sum(case when o.status = 'cancelled' then 1 else 0 end)/count(o.order_id),1) as cancellation_pct
  from orders o 
  join stores s on o.store_code = s.store_code 

  group by s.store_name)
  SELECT
    store_name,
    p1_totals,
    p2_totals,
    p2_cancelled,
    ROUND(100.0 * p2_cancelled / p2_totals, 1) AS p2_cancellation_pct,
    company_cancellation_rate
FROM store_rates
CROSS JOIN company_rate
WHERE p1_totals >= 20
  AND p2_totals >= 20
  AND (100.0 * p2_cancelled / p2_totals) > company_cancellation_rate;
  