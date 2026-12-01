
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(i.invoice_id) AS total_invoices,
    ROUND(COALESCE(SUM(i.total), 0), 2) AS total_spending,
    ROUND(AVG(i.total), 2) AS average_invoice,
    ROUND(MAX(i.total), 2) AS highest_invoice,
    ROUND(MIN(i.total), 2) AS lowest_invoice
FROM customer c
LEFT JOIN invoice i
    ON c.customer_id = i.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
ORDER BY total_spending DESC;
