-- Find customers who have never made a purchase

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    c.country
FROM customer c
WHERE NOT EXISTS (
    SELECT 1
    FROM invoice i
    WHERE i.customer_id = c.customer_id
)
ORDER BY c.customer_id;