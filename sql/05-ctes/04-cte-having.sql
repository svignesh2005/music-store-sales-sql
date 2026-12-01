WITH country_summary AS (
    SELECT
        country,
        COUNT(customer_id) AS total_customers
    FROM customer
    GROUP BY country
    HAVING COUNT(customer_id) > 2
)
SELECT
    country,
    total_customers
FROM country_summary
ORDER BY total_customers DESC;