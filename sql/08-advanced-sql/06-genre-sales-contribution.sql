
WITH genre_sales AS (
    SELECT
        g.genre_id,
        g.name AS genre_name,
        COUNT(DISTINCT i.invoice_id) AS total_invoices,
        COUNT(il.invoice_line_id) AS tracks_sold,
        SUM(il.unit_price * il.quantity) AS total_revenue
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
)
SELECT
    genre_name,
    total_invoices,
    tracks_sold,
    ROUND(total_revenue, 2) AS total_revenue,
    ROUND(
        total_revenue / SUM(total_revenue) OVER () * 100,
        2
    ) AS revenue_percentage
FROM genre_sales
ORDER BY total_revenue DESC;
