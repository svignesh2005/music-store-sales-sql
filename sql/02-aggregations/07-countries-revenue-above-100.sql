
-- Find countries with total revenue greater than 100

SELECT
    billing_country,
    SUM(total) AS total_revenue
FROM invoice
GROUP BY billing_country
HAVING SUM(total) > 100
ORDER BY total_revenue DESC;
