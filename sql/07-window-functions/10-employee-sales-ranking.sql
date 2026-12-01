
SELECT
    e.employee_id,
    e.first_name,
    e.last_name,
    COUNT(DISTINCT c.customer_id) AS customers_handled,
    ROUND(COALESCE(SUM(i.total), 0), 2) AS total_sales,
    RANK() OVER (
        ORDER BY COALESCE(SUM(i.total), 0) DESC
    ) AS sales_rank
FROM employee e
LEFT JOIN customer c
    ON e.employee_id = c.support_rep_id
LEFT JOIN invoice i
    ON c.customer_id = i.customer_id
GROUP BY
    e.employee_id,
    e.first_name,
    e.last_name
ORDER BY sales_rank;
