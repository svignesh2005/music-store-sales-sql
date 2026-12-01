SELECT
    ar.artist_id,
    ar.name AS artist_name,
    ROUND(SUM(il.unit_price * il.quantity), 2) AS total_revenue,
    RANK() OVER (
        ORDER BY SUM(il.unit_price * il.quantity) DESC
    ) AS sales_rank
FROM artist ar
JOIN album al
    ON ar.artist_id = al.artist_id
JOIN track t
    ON al.album_id = t.album_id
JOIN invoice_line il
    ON t.track_id = il.track_id
GROUP BY
    ar.artist_id,
    ar.name
ORDER BY sales_rank;