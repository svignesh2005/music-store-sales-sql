-- Find customers who spent more than customer ID 1

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    SUM(i.total) AS total_spending
FROM customer c
INNER JOIN invoice i
    ON c.customer_id = i.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
HAVING SUM(i.total) > (
    SELECT SUM(total)
    FROM invoice
    WHERE customer_id = 1
)
ORDER BY total_spending DESC;