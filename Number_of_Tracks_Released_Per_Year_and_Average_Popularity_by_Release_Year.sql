--Number of Tracks Released Per Year and Average Popularity by Release Year


SELECT
    release_year,
    COUNT(*) AS total_tracks,
    ROUND(AVG(popularity),2) AS avg_popularity
FROM tracks
GROUP BY release_year
ORDER BY release_year;