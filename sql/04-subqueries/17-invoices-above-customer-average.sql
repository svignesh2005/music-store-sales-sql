-- Find invoices greater than each customer's average invoice amount

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    i.invoice_id,
    i.total AS invoice_amount
FROM customer c
INNER JOIN invoice i
    ON c.customer_id = i.customer_id
WHERE i.total > (
    SELECT AVG(i2.total)
    FROM invoice i2
    WHERE i2.customer_id = c.customer_id
)
ORDER BY c.customer_id, i.total DESC;