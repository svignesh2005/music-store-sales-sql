-- Find customers who purchased the most expensive tracks

SELECT
    c.customer_id,
    c.first_name,
    c.last_name
FROM customer c
WHERE EXISTS (
    SELECT 1
    FROM invoice i
    INNER JOIN invoice_line il
        ON i.invoice_id = il.invoice_id
    INNER JOIN track t
        ON il.track_id = t.track_id
    WHERE i.customer_id = c.customer_id
      AND t.unit_price = (
          SELECT MAX(unit_price)
          FROM track
      )
)
ORDER BY c.customer_id;