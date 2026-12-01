SELECT
    g.genre_id,
    g.name AS genre_name,
    COUNT(DISTINCT i.customer_id) AS unique_customers,
    COUNT(DISTINCT i.invoice_id) AS total_invoices,
    SUM(il.quantity) AS total_tracks_purchased,
    ROUND(SUM(il.unit_price * il.quantity), 2) AS total_revenue,
    ROUND(
        SUM(il.unit_price * il.quantity) /
        NULLIF(COUNT(DISTINCT i.customer_id), 0),
        2
    ) AS revenue_per_customer
FROM genre g
JOIN track t
    ON g.genre_id = t.genre_id
JOIN invoice_line il
    ON t.track_id = il.track_id
JOIN invoice i
    ON il.invoice_id = i.invoice_id
GROUP BY
    g.genre_id,
    g.name
ORDER BY total_tracks_purchased DESC;