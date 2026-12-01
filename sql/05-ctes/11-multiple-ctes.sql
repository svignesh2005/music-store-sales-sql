WITH country_revenue AS (
    SELECT
        billing_country AS country,
        SUM(total) AS total_revenue
    FROM invoice
    GROUP BY billing_country
),
country_customers AS (
    SELECT
        country,
        COUNT(customer_id) AS total_customers
    FROM customer
    GROUP BY country
)
SELECT
    cr.country,
    cr.total_revenue,
    cc.total_customers
FROM country_revenue cr
INNER JOIN country_customers cc
    ON cr.country = cc.country
ORDER BY cr.total_revenue DESC;