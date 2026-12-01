WITH indian_customers AS (
    SELECT
        customer_id,
        first_name,
        last_name,
        email,
        country
    FROM customer
    WHERE country = 'India'
)
SELECT *
FROM indian_customers
ORDER BY customer_id;