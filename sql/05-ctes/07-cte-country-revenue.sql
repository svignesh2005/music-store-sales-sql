WITH country_revenue AS (
    SELECT
        billing_country,
        SUM(total) AS total_revenue
    FROM invoice
    GROUP BY billing_country
)
SELECT
    billing_country,
    total_revenue
FROM country_revenue
ORDER BY total_revenue DESC;