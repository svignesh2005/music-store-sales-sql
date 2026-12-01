
WITH track_categories AS (
    SELECT
        track_id,
        name AS track_name,
        unit_price,
        CASE
            WHEN unit_price < 1.00 THEN 'Budget'
            WHEN unit_price < 1.50 THEN 'Standard'
            ELSE 'Premium'
        END AS price_category
    FROM track
)
SELECT
    price_category,
    COUNT(*) AS total_tracks,
    ROUND(AVG(unit_price), 2) AS average_price,
    ROUND(MIN(unit_price), 2) AS minimum_price,
    ROUND(MAX(unit_price), 2) AS maximum_price
FROM track_categories
GROUP BY price_category
ORDER BY
    CASE price_category
        WHEN 'Budget' THEN 1
        WHEN 'Standard' THEN 2
        WHEN 'Premium' THEN 3
    END;
