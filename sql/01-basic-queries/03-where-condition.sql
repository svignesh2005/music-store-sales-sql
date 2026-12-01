-- Step 4.3: Retrieve customers from India

SELECT
    customer_id,
    first_name,
    last_name,
    country
FROM customer
WHERE country = 'India';