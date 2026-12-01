WITH artist_analysis AS (
    SELECT
        ar.artist_id,
        ar.name AS artist_name,
        COUNT(al.album_id) AS total_albums
    FROM artist ar
    LEFT JOIN album al
        ON ar.artist_id = al.artist_id
    GROUP BY
        ar.artist_id,
        ar.name
)
SELECT
    artist_id,
    artist_name,
    total_albums
FROM artist_analysis
ORDER BY total_albums DESC, artist_name ASC;