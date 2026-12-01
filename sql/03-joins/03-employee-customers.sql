-- Display employee details along with the customers they support

SELECT
    e.employee_id,
    e.first_name AS employee_first_name,
    e.last_name AS employee_last_name,
    c.customer_id,
    c.first_name AS customer_first_name,
    c.last_name AS customer_last_name,
    c.country
FROM employee e
INNER JOIN customer c
    ON e.employee_id = c.support_rep_id
ORDER BY e.employee_id, c.customer_id;