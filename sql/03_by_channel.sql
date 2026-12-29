SELECT
    COALESCE(c.sign_up_channel, 'Unregistered') AS channel,

    COUNT(o.order_id) AS total_orders,

    SUM(CASE WHEN o.status = 'delivered'
        THEN 1 ELSE 0 END) AS delivered_orders,

    SUM(CASE WHEN o.status = 'cancelled'
        THEN 1 ELSE 0 END) AS cancelled_orders,

    -- Period 1 counts
    SUM(CASE
        WHEN o.order_date BETWEEN '2026-08-01' AND '2026-09-30'
        AND o.status = 'delivered'
        THEN 1 ELSE 0
    END) AS p1_delivered,

    SUM(CASE
        WHEN o.order_date BETWEEN '2026-08-01' AND '2026-09-30'
        AND o.status = 'cancelled'
        THEN 1 ELSE 0
    END) AS p1_cancelled,

    -- Period 2 counts
    SUM(CASE
        WHEN o.order_date BETWEEN '2026-10-01' AND '2026-11-30'
        AND o.status = 'delivered'
        THEN 1 ELSE 0
    END) AS p2_delivered,

    SUM(CASE
        WHEN o.order_date BETWEEN '2026-10-01' AND '2026-11-30'
        AND o.status = 'cancelled'
        THEN 1 ELSE 0
    END) AS p2_cancelled,

    -- Period 1 cancellation rate
    ROUND(
        100.0 * SUM(CASE
            WHEN o.order_date BETWEEN '2026-08-01' AND '2026-09-30'
            AND o.status = 'cancelled'
            THEN 1 ELSE 0
        END)
        /
        NULLIF(SUM(CASE
            WHEN o.order_date BETWEEN '2026-08-01' AND '2026-09-30'
            THEN 1 ELSE 0
        END), 0),
        1
    ) AS p1_cancellation_pct,

    -- Period 2 cancellation rate
    ROUND(
        100.0 * SUM(CASE
            WHEN o.order_date BETWEEN '2026-10-01' AND '2026-11-30'
            AND o.status = 'cancelled'
            THEN 1 ELSE 0
        END)
        /
        NULLIF(SUM(CASE
            WHEN o.order_date BETWEEN '2026-10-01' AND '2026-11-30'
            THEN 1 ELSE 0
        END), 0),
        1
    ) AS p2_cancellation_pct

FROM orders o

LEFT JOIN customers c
    ON o.customer_id = c.customer_id

GROUP BY channel
ORDER BY channel;
