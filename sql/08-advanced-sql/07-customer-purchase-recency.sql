
WITH customer_activity AS (
    SELECT
        c.customer_id,
        c.first_name,
        c.last_name,
        COUNT(i.invoice_id) AS total_invoices,
        MAX(i.invoice_date) AS last_purchase_date
    FROM customer c
    LEFT JOIN invoice i
        ON c.customer_id = i.customer_id
    GROUP BY
        c.customer_id,
        c.first_name,
        c.last_name
)
SELECT
    customer_id,
    first_name,
    last_name,
    total_invoices,
    last_purchase_date,
    CURRENT_DATE - last_purchase_date::DATE AS days_since_last_purchase,
    CASE
        WHEN last_purchase_date IS NULL THEN 'Never Purchased'
        WHEN CURRENT_DATE - last_purchase_date::DATE <= 365 THEN 'Recent Customer'
        WHEN CURRENT_DATE - last_purchase_date::DATE <= 730 THEN 'Inactive Customer'
        ELSE 'Long Inactive Customer'
    END AS customer_status
FROM customer_activity
ORDER BY last_purchase_date DESC NULLS LAST;
