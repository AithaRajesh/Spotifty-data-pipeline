--Most Productive artists


SELECT
    artists AS artist_name,
    COUNT(DISTINCT name) AS total_tracks
FROM tracks
GROUP BY artists
ORDER BY total_tracks DESC
LIMIT 20;