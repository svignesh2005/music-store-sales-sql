-- Find albums containing more tracks than the average album

SELECT
    al.album_id,
    al.title AS album_title,
    COUNT(t.track_id) AS total_tracks
FROM album al
INNER JOIN track t
    ON al.album_id = t.album_id
GROUP BY al.album_id, al.title
HAVING COUNT(t.track_id) > (
    SELECT AVG(album_track_count)
    FROM (
        SELECT COUNT(*) AS album_track_count
        FROM track
        WHERE album_id IS NOT NULL
        GROUP BY album_id
    ) AS album_counts
)
ORDER BY total_tracks DESC;