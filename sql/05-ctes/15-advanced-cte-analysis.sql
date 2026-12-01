WITH genre_sales AS (
    SELECT
        g.genre_id,
        g.name AS genre_name,
        COUNT(DISTINCT i.invoice_id) AS total_invoices,
        SUM(il.quantity) AS units_sold,
        SUM(il.quantity * il.unit_price) AS total_revenue
    FROM genre g
    INNER JOIN track t
        ON g.genre_id = t.genre_id
    INNER JOIN invoice_line il
        ON t.track_id = il.track_id
    INNER JOIN invoice i
        ON il.invoice_id = i.invoice_id
    GROUP BY
        g.genre_id,
        g.name
),
ranked_genres AS (
    SELECT
        genre_id,
        genre_name,
        total_invoices,
        units_sold,
        total_revenue,
        RANK() OVER (ORDER BY total_revenue DESC) AS sales_rank
    FROM genre_sales
)
SELECT
    genre_id,
    genre_name,
    total_invoices,
    units_sold,
    ROUND(total_revenue, 2) AS total_revenue,
    sales_rank
FROM ranked_genres
ORDER BY sales_rank
LIMIT 10;