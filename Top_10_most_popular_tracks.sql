--Top 10 most popular tracks


SELECT
    name AS track_name,
    artists AS artist_name,
    popularity
FROM tracks
ORDER BY popularity DESC
LIMIT 10;