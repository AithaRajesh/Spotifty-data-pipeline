--Evolution of Danceability Over Time


SELECT
    (release_year/10)*10 AS decade,
    ROUND(AVG(danceability),3) AS avg_danceability
FROM tracks
GROUP BY decade
ORDER BY decade;