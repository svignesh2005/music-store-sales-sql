WITH invoice_analysis AS (
    SELECT
        invoice_id,
        customer_id,
        invoice_date,
        total,
        CASE
            WHEN total > 10 THEN 'High Value'
            WHEN total >= 5 THEN 'Medium Value'
            ELSE 'Low Value'
        END AS invoice_category
    FROM invoice
)
SELECT
    invoice_id,
    customer_id,
    invoice_date,
    total,
    invoice_category
FROM invoice_analysis
ORDER BY total DESC;