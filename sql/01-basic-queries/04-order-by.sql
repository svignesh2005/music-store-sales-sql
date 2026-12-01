-- Step 4.4: Sort customers by first name

SELECT
    customer_id,
    first_name,
    last_name,
    country
FROM customer
ORDER BY first_name ASC;