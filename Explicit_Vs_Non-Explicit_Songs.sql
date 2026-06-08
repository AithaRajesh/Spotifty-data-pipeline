--Explicit vs Non-Explicit Songs


SELECT
    explicit,
    COUNT(*) AS track_count
FROM tracks
GROUP BY explicit;