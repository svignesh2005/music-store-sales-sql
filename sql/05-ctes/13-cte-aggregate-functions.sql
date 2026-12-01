WITH country_invoice_summary AS (
    SELECT
        billing_country,
        COUNT(invoice_id) AS total_invoices,
        SUM(total) AS total_revenue,
        AVG(total) AS average_invoice
    FROM invoice
    GROUP BY billing_country
)
SELECT
    billing_country,
    total_invoices,
    total_revenue,
    ROUND(average_invoice, 2) AS average_invoice
FROM country_invoice_summary
ORDER BY total_revenue DESC;