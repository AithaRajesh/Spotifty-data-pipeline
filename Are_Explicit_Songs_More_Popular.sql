--Are Explicit Songs More Popular


SELECT
    explicit,
    COUNT(*) AS tracks,
    ROUND(AVG(popularity),2) AS avg_popularity
FROM tracks
GROUP BY explicit;