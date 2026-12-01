WITH country_customers AS (
    SELECT
        country,
        COUNT(customer_id) AS total_customers
    FROM customer
    GROUP BY country
)
SELECT
    country,
    total_customers
FROM country_customers
ORDER BY total_customers DESC, country ASC;