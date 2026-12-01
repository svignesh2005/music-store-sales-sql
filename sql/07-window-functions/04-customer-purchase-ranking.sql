SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(i.invoice_id) AS total_purchases,
    RANK() OVER (
        ORDER BY COUNT(i.invoice_id) DESC
    ) AS purchase_rank
FROM customer c
LEFT JOIN invoice i
    ON c.customer_id = i.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
ORDER BY purchase_rank;