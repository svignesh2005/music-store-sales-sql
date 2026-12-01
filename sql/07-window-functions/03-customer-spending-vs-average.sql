SELECT
    customer_id,
    first_name,
    last_name,
    total_spending,
    average_spending,
    ROUND(total_spending - average_spending, 2) AS difference_from_average,
    CASE
        WHEN total_spending > average_spending THEN 'Above Average'
        WHEN total_spending < average_spending THEN 'Below Average'
        ELSE 'Average'
    END AS spending_category
FROM (
    SELECT
        c.customer_id,
        c.first_name,
        c.last_name,
        ROUND(SUM(i.total), 2) AS total_spending,
        ROUND(AVG(SUM(i.total)) OVER (), 2) AS average_spending
    FROM customer c
    JOIN invoice i
        ON c.customer_id = i.customer_id
    GROUP BY
        c.customer_id,
        c.first_name,
        c.last_name
) AS customer_analysis
ORDER BY total_spending DESC;