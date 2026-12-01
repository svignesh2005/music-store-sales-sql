-- Find customers who purchased every track in the Rock genre

SELECT
    c.customer_id,
    c.first_name,
    c.last_name
FROM customer c
WHERE NOT EXISTS (
    SELECT 1
    FROM track t
    INNER JOIN genre g
        ON t.genre_id = g.genre_id
    WHERE g.name = 'Rock'
      AND NOT EXISTS (
          SELECT 1
          FROM invoice i
          INNER JOIN invoice_line il
              ON i.invoice_id = il.invoice_id
          WHERE i.customer_id = c.customer_id
            AND il.track_id = t.track_id
      )
)
ORDER BY c.customer_id;