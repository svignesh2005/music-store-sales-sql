-- Display track details along with their genre names

SELECT
    t.track_id,
    t.name AS track_name,
    g.name AS genre_name
FROM track t
INNER JOIN genre g
    ON t.genre_id = g.genre_id
ORDER BY g.name, t.name;