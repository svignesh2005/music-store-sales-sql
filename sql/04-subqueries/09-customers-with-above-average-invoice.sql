-- Find customers who have at least one invoice above the average invoice amount

SELECT
    c.customer_id,
    c.first_name,
    c.last_name
FROM customer c
WHERE EXISTS (
    SELECT 1
    FROM invoice i
    WHERE i.customer_id = c.customer_id
      AND i.total > (
          SELECT AVG(total)
          FROM invoice
      )
)
ORDER BY c.customer_id;