select s.store_code,s.store_name,
sum(case when o.order_date between '2026-08-01' and '2026-09-30' and o.status = 'delivered' then 1 else 0 end )
as period1_delivered,
sum(case when o.order_date between '2026-08-01' and '2026-09-30' and o.status  = 'cancelled' then 1 else 0 end)
as period1_cancelled,
sum(case when o.order_date between '2026-10-01' and '2026-11-30' and o.status  = 'delivered' then 1 else 0 end)
as period2_delivered,
sum(case when o.order_date between '2026-10-01' and '2026-11-30' and o.status  = 'cancelled' then 1 else 0 end)
as period2_cancelled,
round(100.0* sum(case when o.order_date between '2026-08-01' and '2026-09-30' and o.status = 'cancelled' then 1 else 0 end)/
      nullif(sum(case when o.order_date between '2026-08-01' and '2026-09-30' then 1 else 0 end), 0), 1) as period1_cancel_rate,

round(100.0 * sum(case when o.order_date between '2026-10-01' and '2026-11-30' and o.status = 'cancelled' then 1 else 0 end) /
      nullif(sum(case when o.order_date between '2026-10-01' and '2026-11-30' then 1 else 0 end), 0), 1 )as period2_cancel_rate,

CASE
    WHEN
        SUM(CASE
            WHEN o.order_date BETWEEN '2026-08-01' AND '2026-09-30'
            THEN 1 ELSE 0
        END) >= 20
        AND
        SUM(CASE
            WHEN o.order_date BETWEEN '2026-10-01' AND '2026-11-30'
            THEN 1 ELSE 0
        END) >= 20
    THEN 'Reliable'
    ELSE 'Below threshold'
END AS reliability_status
from stores s left join orders o on s.store_code = o.store_code 
group by s.store_code,s.store_name
order by s.store_name

