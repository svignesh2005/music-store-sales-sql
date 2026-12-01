-- Find customers whose total spending is greater than average customer spending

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
    SELECT AVG(customer_total)
    FROM (
        SELECT
            SUM(total) AS customer_total
        FROM invoice
        GROUP BY customer_id
    ) AS customer_spending
)
ORDER BY total_spending DESC;