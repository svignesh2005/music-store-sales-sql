-- Find tracks that have never been purchased

SELECT
    t.track_id,
    t.name AS track_name,
    t.unit_price
FROM track t
WHERE NOT EXISTS (
    SELECT 1
    FROM invoice_line il
    WHERE il.track_id = t.track_id
)
ORDER BY t.track_id;