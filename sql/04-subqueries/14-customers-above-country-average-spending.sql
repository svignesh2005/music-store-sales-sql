-- Find customers who spend more than the average customer in their country

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    c.country,
    SUM(i.total) AS total_spending
FROM customer c
INNER JOIN invoice i
    ON c.customer_id = i.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name,
    c.country
HAVING SUM(i.total) > (
    SELECT AVG(customer_spending)
    FROM (
        SELECT
            c2.customer_id,
            SUM(i2.total) AS customer_spending
        FROM customer c2
        INNER JOIN invoice i2
            ON c2.customer_id = i2.customer_id
        WHERE c2.country = c.country
        GROUP BY c2.customer_id
    ) AS country_spending
)
ORDER BY c.country, total_spending DESC;