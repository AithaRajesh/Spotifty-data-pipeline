--Longest Tracks


SELECT
    name AS track_name,
    artists AS artist_name,
    duration_minutes
FROM tracks
ORDER BY duration_minutes DESC
LIMIT 10;