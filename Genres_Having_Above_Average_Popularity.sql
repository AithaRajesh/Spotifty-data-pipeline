--Genres Having Above Average Popularity

WITH genre_stats AS
(
    SELECT
        genres,
        AVG(popularity) AS avg_popularity
    FROM artists
    GROUP BY genres
)

SELECT *
FROM genre_stats
WHERE avg_popularity >
(
    SELECT AVG(popularity)
    FROM artists
)
ORDER BY avg_popularity DESC;