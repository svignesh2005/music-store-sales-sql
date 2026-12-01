-- Find tracks priced higher than all tracks in the Rock genre

SELECT
    t.track_id,
    t.name AS track_name,
    t.unit_price
FROM track t
WHERE t.unit_price > ALL (
    SELECT t2.unit_price
    FROM track t2
    INNER JOIN genre g
        ON t2.genre_id = g.genre_id
    WHERE g.name = 'Rock'
)
ORDER BY t.track_id;