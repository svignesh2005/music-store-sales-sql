-- Find tracks with the highest unit price

SELECT
    track_id,
    name AS track_name,
    unit_price
FROM track
WHERE unit_price = (
    SELECT MAX(unit_price)
    FROM track
)
ORDER BY track_id;