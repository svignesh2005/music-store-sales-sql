-- Display playlist details along with their track information

SELECT
    p.playlist_id,
    p.name AS playlist_name,
    t.track_id,
    t.name AS track_name
FROM playlist p
INNER JOIN playlist_track pt
    ON p.playlist_id = pt.playlist_id
INNER JOIN track t
    ON pt.track_id = t.track_id
ORDER BY p.playlist_id, t.track_id;