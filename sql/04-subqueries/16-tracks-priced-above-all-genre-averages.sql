-- Find tracks priced higher than the average price of every genre

SELECT
    t.track_id,
    t.name AS track_name,
    t.unit_price
FROM track t
WHERE t.unit_price > ALL (
    SELECT AVG(t2.unit_price)
    FROM track t2
    INNER JOIN genre g
        ON t2.genre_id = g.genre_id
    GROUP BY g.genre_id
)
ORDER BY t.track_id;