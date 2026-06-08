#Most Danceable Songs


SELECT
    name AS track_name,
    AVG(danceability) AS danceability
FROM tracks
GROUP BY name
ORDER BY danceability DESC
LIMIT 20;