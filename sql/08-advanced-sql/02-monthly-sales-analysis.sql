
SELECT
    EXTRACT(YEAR FROM invoice_date) AS sales_year,
    EXTRACT(MONTH FROM invoice_date) AS sales_month,
    TO_CHAR(invoice_date, 'Month') AS month_name,
    COUNT(invoice_id) AS total_invoices,
    ROUND(SUM(total), 2) AS monthly_revenue,
    ROUND(AVG(total), 2) AS average_invoice
FROM invoice
GROUP BY
    EXTRACT(YEAR FROM invoice_date),
    EXTRACT(MONTH FROM invoice_date),
    TO_CHAR(invoice_date, 'Month')
ORDER BY
    sales_year,
    sales_month;
