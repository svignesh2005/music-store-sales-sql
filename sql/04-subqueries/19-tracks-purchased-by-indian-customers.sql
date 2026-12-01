-- Find tracks purchased by customers from India

SELECT DISTINCT
    t.track_id,
    t.name AS track_name,
    t.unit_price
FROM track t
WHERE t.track_id IN (
    SELECT il.track_id
    FROM invoice_line il
    INNER JOIN invoice i
        ON il.invoice_id = i.invoice_id
    INNER JOIN customer c
        ON i.customer_id = c.customer_id
    WHERE c.country = 'India'
)
ORDER BY t.track_id;