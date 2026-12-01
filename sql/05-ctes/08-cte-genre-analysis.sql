WITH genre_analysis AS (
    SELECT
        g.genre_id,
        g.name AS genre_name,
        COUNT(t.track_id) AS total_tracks
    FROM genre g
    LEFT JOIN track t
        ON g.genre_id = t.genre_id
    GROUP BY
        g.genre_id,
        g.name
)
SELECT
    genre_id,
    genre_name,
    total_tracks
FROM genre_analysis
ORDER BY total_tracks DESC, genre_name ASC;