SELECT
    billing_country,
    COUNT(invoice_id) AS total_invoices,
    ROUND(SUM(total), 2) AS total_revenue,
    RANK() OVER (
        ORDER BY SUM(total) DESC
    ) AS revenue_rank
FROM invoice
GROUP BY billing_country
ORDER BY revenue_rank;