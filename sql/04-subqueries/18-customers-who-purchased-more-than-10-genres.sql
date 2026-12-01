-- Find customers who purchased tracks from more than 10 genres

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
    WHERE t.genre_id IS NOT NULL
    GROUP BY i.customer_id
    HAVING COUNT(DISTINCT t.genre_id) > 10
)
ORDER BY c.customer_id;