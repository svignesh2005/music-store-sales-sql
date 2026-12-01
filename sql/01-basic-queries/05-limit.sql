-- Step 4.5: Retrieve only the first 10 customers

SELECT
    customer_id,
    first_name,
    last_name,
    country
FROM customer
ORDER BY customer_id ASC
LIMIT 10;