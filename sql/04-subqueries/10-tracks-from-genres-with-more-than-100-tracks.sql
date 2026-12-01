-- Find tracks belonging to genres with more than 100 tracks

SELECT
    t.track_id,
    t.name AS track_name,
    g.name AS genre_name
FROM track t
INNER JOIN genre g
    ON t.genre_id = g.genre_id
WHERE t.genre_id IN (
    SELECT genre_id
    FROM track
    GROUP BY genre_id
    HAVING COUNT(*) > 100
)
ORDER BY g.name, t.track_id;