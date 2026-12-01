-- Display track details along with album and artist names

SELECT
    t.track_id,
    t.name AS track_name,
    al.title AS album_name,
    ar.name AS artist_name
FROM track t
INNER JOIN album al
    ON t.album_id = al.album_id
INNER JOIN artist ar
    ON al.artist_id = ar.artist_id
ORDER BY ar.name, al.title, t.name;