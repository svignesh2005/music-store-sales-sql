SELECT
    customer_id,
    first_name,
    last_name,
    total_spending,
    customer_rank
FROM (
    SELECT
        c.customer_id,
        c.first_name,
        c.last_name,
        ROUND(SUM(i.total), 2) AS total_spending,
        ROW_NUMBER() OVER (
            ORDER BY SUM(i.total) DESC, c.customer_id
        ) AS customer_rank
    FROM customer c
    JOIN invoice i
        ON c.customer_id = i.customer_id
    GROUP BY
        c.customer_id,
        c.first_name,
        c.last_name
) AS ranked_customers
WHERE customer_rank <= 10
ORDER BY customer_rank;