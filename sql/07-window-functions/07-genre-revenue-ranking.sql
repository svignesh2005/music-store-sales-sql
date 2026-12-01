SELECT
    g.genre_id,
    g.name AS genre_name,
    COUNT(il.invoice_line_id) AS tracks_sold,
    ROUND(SUM(il.unit_price * il.quantity), 2) AS total_revenue,
    DENSE_RANK() OVER (
        ORDER BY SUM(il.unit_price * il.quantity) DESC
    ) AS revenue_rank
FROM genre g
JOIN track t
    ON g.genre_id = t.genre_id
JOIN invoice_line il
    ON t.track_id = il.track_id
GROUP BY
    g.genre_id,
    g.name
ORDER BY revenue_rank;