
WITH customer_spending AS (
    SELECT
        c.customer_id,
        c.first_name,
        c.last_name,
        COALESCE(SUM(i.total), 0) AS total_spending
    FROM customer c
    LEFT JOIN invoice i
        ON c.customer_id = i.customer_id
    GROUP BY
        c.customer_id,
        c.first_name,
        c.last_name
)
SELECT
    customer_id,
    first_name,
    last_name,
    ROUND(total_spending, 2) AS total_spending,
    CASE
        WHEN total_spending >= 45 THEN 'Premium Customer'
        WHEN total_spending >= 40 THEN 'Regular Customer'
        ELSE 'Low Spending Customer'
    END AS customer_category
FROM customer_spending
ORDER BY total_spending DESC;
