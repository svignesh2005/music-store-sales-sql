SELECT
    t.track_id,
    t.name AS track_name,
    ar.name AS artist_name,
    COUNT(il.invoice_line_id) AS times_sold,
    ROUND(SUM(il.unit_price * il.quantity), 2) AS total_revenue
FROM track t
JOIN album al
    ON t.album_id = al.album_id
JOIN artist ar
    ON al.artist_id = ar.artist_id
JOIN invoice_line il
    ON t.track_id = il.track_id
GROUP BY
    t.track_id,
    t.name,
    ar.name
ORDER BY times_sold DESC, total_revenue DESC
LIMIT 10;
