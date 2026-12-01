WITH customer_purchases AS (
    SELECT
        c.customer_id,
        c.first_name,
        c.last_name,
        i.invoice_id,
        i.invoice_date,
        i.total
    FROM customer c
    INNER JOIN invoice i
        ON c.customer_id = i.customer_id
)
SELECT *
FROM customer_purchases
ORDER BY customer_id, invoice_id;