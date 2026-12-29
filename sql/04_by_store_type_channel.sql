SELECT
    s.store_type,
    COALESCE(c.sign_up_channel, 'Unregistered') AS channel,

    COUNT(o.order_id) AS total_orders,

    SUM(CASE WHEN o.status = 'delivered'
        THEN 1 ELSE 0 END) AS delivered_orders,

    SUM(CASE WHEN o.status = 'cancelled'
        THEN 1 ELSE 0 END) AS cancelled_orders,

    SUM(CASE
        WHEN o.order_date BETWEEN '2026-08-01' AND '2026-09-30'
         AND o.status = 'cancelled'
        THEN 1 ELSE 0 END) AS p1_cancelled,

    SUM(CASE
        WHEN o.order_date BETWEEN '2026-08-01' AND '2026-09-30'
        THEN 1 ELSE 0 END) AS p1_total,

    ROUND(
        100.0 * SUM(CASE
            WHEN o.order_date BETWEEN '2026-08-01' AND '2026-09-30'
             AND o.status = 'cancelled'
            THEN 1 ELSE 0 END)
        /
        NULLIF(SUM(CASE
            WHEN o.order_date BETWEEN '2026-08-01' AND '2026-09-30'
            THEN 1 ELSE 0 END), 0), 1
    ) AS p1_cancellation_pct,

    SUM(CASE
        WHEN o.order_date BETWEEN '2026-10-01' AND '2026-11-30'
         AND o.status = 'cancelled'
        THEN 1 ELSE 0 END) AS p2_cancelled,

    SUM(CASE
        WHEN o.order_date BETWEEN '2026-10-01' AND '2026-11-30'
        THEN 1 ELSE 0 END) AS p2_total,

    ROUND(
        100.0 * SUM(CASE
            WHEN o.order_date BETWEEN '2026-10-01' AND '2026-11-30'
             AND o.status = 'cancelled'
            THEN 1 ELSE 0 END)
        /
        NULLIF(SUM(CASE
            WHEN o.order_date BETWEEN '2026-10-01' AND '2026-11-30'
            THEN 1 ELSE 0 END), 0), 1
    ) AS p2_cancellation_pct

FROM orders o
LEFT JOIN customers c
    ON o.customer_id = c.customer_id
LEFT JOIN stores s
    ON o.store_code = s.store_code

GROUP BY
    s.store_type,
    COALESCE(c.sign_up_channel, 'Unregistered')

ORDER BY
    s.store_type,
    channel;