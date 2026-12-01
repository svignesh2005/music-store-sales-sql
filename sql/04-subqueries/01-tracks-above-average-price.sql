-- Find tracks with a unit price greater than the average track price

SELECT
    track_id,
    name AS track_name,
    unit_price
FROM track
WHERE unit_price > (
    SELECT AVG(unit_price)
    FROM track
)
ORDER BY unit_price DESC;