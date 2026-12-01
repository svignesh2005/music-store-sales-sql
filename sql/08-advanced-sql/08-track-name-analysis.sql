
WITH track_details AS (
    SELECT
        track_id,
        name AS track_name,
        LENGTH(name) AS name_length,
        UPPER(LEFT(name, 1)) AS first_letter
    FROM track
)
SELECT
    track_id,
    track_name,
    name_length,
    first_letter,
    CASE
        WHEN name_length >= 30 THEN 'Long Title'
        WHEN name_length >= 15 THEN 'Medium Title'
        ELSE 'Short Title'
    END AS title_category
FROM track_details
ORDER BY name_length DESC, track_name ASC
LIMIT 20;
