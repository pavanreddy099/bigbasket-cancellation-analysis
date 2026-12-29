 select case when order_date between '2026-08-01' and '2026-09-30' then 'period 1' ELSE 'period 2'
  end as period,
  count(*) as orders_count,
  sum(case when status  = 'delivered' then 1 else 0 end) as delivered_orders,
  sum(case when status = 'cancelled' then 1 else 0 end) as cancelled_orders,
  
  round(100.0* sum(case when status = 'cancelled' then 1 else 0 end )/count(*),1) as cancellation_pct,
  sum(case when status  = 'cancelled' then order_value else 0 end) as lost_revenue,
  sum(case when status = 'delivered' then order_value else 0 end) as total_revenue
  from orders
  where order_date between '2026-08-01' and '2026-11-30'
  group by period
  order by period;
  