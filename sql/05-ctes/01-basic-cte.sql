WITH customer_list AS (
    SELECT
        customer_id,
        first_name,
        last_name,
        country
    FROM customer
)
SELECT *
FROM customer_list
ORDER BY customer_id;