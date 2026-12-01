SELECT
    t.track_id,
    t.name AS track_name,
    COUNT(il.invoice_line_id) AS times_sold,
    ROUND(SUM(il.unit_price * il.quantity), 2) AS total_revenue,
    ROW_NUMBER() OVER (
        ORDER BY COUNT(il.invoice_line_id) DESC,
                 SUM(il.unit_price * il.quantity) DESC,
                 t.track_id
    ) AS sales_rank
FROM track t
JOIN invoice_line il
    ON t.track_id = il.track_id
GROUP BY
    t.track_id,
    t.name
ORDER BY sales_rank
LIMIT 20;