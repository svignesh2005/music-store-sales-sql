SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(i.invoice_id) AS purchase_count,
    ROUND(SUM(i.total), 2) AS total_spending
FROM customer c
LEFT JOIN invoice i
    ON c.customer_id = i.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
ORDER BY
    purchase_count DESC,
    total_spending DESC;