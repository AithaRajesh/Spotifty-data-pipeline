--Correlation Analysis(Danceability Vs Popularity)


SELECT
    ROUND(danceability,1) AS dance_bucket,
    COUNT(*) AS tracks,
    ROUND(AVG(popularity),2) AS avg_popularity
FROM tracks
GROUP BY dance_bucket
ORDER BY dance_bucket;