--Top 3 Songs Per Artist


WITH ranked_tracks AS
(
    SELECT
        artists AS artist_name,
        name AS track_name,
        popularity,
        ROW_NUMBER() OVER
        (
            PARTITION BY artists
            ORDER BY popularity DESC
        ) AS rn
    FROM tracks
)

SELECT *
FROM ranked_tracks
WHERE rn <= 3;