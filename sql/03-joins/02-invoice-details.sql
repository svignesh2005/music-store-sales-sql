
-- Display invoice details along with invoice line information

SELECT
    i.invoice_id,
    i.invoice_date,
    i.customer_id,
    il.invoice_line_id,
    il.track_id,
    il.quantity,
    il.unit_price
FROM invoice i
INNER JOIN invoice_line il
    ON i.invoice_id = il.invoice_id
ORDER BY i.invoice_id, il.invoice_line_id;
