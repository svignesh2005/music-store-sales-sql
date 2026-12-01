
WITH invoice_categories AS (
    SELECT
        invoice_id,
        billing_country,
        total,
        CASE
            WHEN total <= 5 THEN 'Low Value'
            WHEN total <= 10 THEN 'Medium Value'
            ELSE 'High Value'
        END AS invoice_category
    FROM invoice
)
SELECT
    billing_country,
    COUNT(invoice_id) AS total_invoices,
    SUM(CASE
        WHEN invoice_category = 'Low Value' THEN 1
        ELSE 0
    END) AS low_value_invoices,
    SUM(CASE
        WHEN invoice_category = 'Medium Value' THEN 1
        ELSE 0
    END) AS medium_value_invoices,
    SUM(CASE
        WHEN invoice_category = 'High Value' THEN 1
        ELSE 0
    END) AS high_value_invoices,
    ROUND(SUM(total), 2) AS total_revenue,
    ROUND(AVG(total), 2) AS average_invoice
FROM invoice_categories
GROUP BY billing_country
ORDER BY total_revenue DESC;
