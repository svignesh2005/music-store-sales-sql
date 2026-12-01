
SELECT
    invoice_id,
    invoice_date,
    customer_id,
    total AS invoice_amount,
    ROUND(
        SUM(total) OVER (
            ORDER BY invoice_date, invoice_id
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ),
        2
    ) AS running_total
FROM invoice
ORDER BY
    invoice_date,
    invoice_id;
