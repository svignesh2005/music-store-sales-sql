SELECT
    ROUND(AVG(customer_total), 2) AS average_customer_spending
FROM (
    SELECT
        customer_id,
        SUM(total) AS customer_total
    FROM invoice
    GROUP BY customer_id
) AS customer_spending;