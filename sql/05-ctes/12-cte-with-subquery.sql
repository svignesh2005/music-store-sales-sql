WITH track_prices AS (
    SELECT
        track_id,
        name AS track_name,
        unit_price
    FROM track
)
SELECT
    track_id,
    track_name,
    unit_price
FROM track_prices
WHERE unit_price > (
    SELECT AVG(unit_price)
    FROM track
)
ORDER BY unit_price DESC, track_name ASC;