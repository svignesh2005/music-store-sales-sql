SELECT
    billing_country,
    COUNT(invoice_id) AS total_invoices,
    COUNT(DISTINCT customer_id) AS total_customers,
    ROUND(SUM(total), 2) AS total_revenue,
    ROUND(AVG(total), 2) AS average_invoice_value
FROM invoice
GROUP BY billing_country
ORDER BY total_revenue DESC;