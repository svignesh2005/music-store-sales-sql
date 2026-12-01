
WITH invoice_categories AS (
    SELECT
        invoice_id,
        total,
        CASE
            WHEN total <= 5 THEN 'Low Value'
            WHEN total <= 10 THEN 'Medium Value'
            ELSE 'High Value'
        END AS invoice_category
    FROM invoice
)
SELECT
    invoice_category,
    COUNT(*) AS total_invoices,
    ROUND(SUM(total), 2) AS total_revenue,
    ROUND(AVG(total), 2) AS average_invoice
FROM invoice_categories
GROUP BY invoice_category
ORDER BY
    CASE invoice_category
        WHEN 'Low Value' THEN 1
        WHEN 'Medium Value' THEN 2
        WHEN 'High Value' THEN 3
    END;
