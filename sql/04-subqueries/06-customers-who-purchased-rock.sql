-- Find customers who purchased tracks from the Rock genre

SELECT
    c.customer_id,
    c.first_name,
    c.last_name
FROM customer c
WHERE c.customer_id IN (
    SELECT i.customer_id
    FROM invoice i
    INNER JOIN invoice_line il
        ON i.invoice_id = il.invoice_id
    INNER JOIN track t
        ON il.track_id = t.track_id
    INNER JOIN genre g
        ON t.genre_id = g.genre_id
    WHERE g.name = 'Rock'
)
ORDER BY c.customer_id;