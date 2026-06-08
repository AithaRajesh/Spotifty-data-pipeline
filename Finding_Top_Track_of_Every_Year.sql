--Finding Top Track of Every Year


WITH ranked_tracks AS
(
    SELECT
        release_year,
        name AS track_name,
        artists AS artist_name,
        popularity,
        ROW_NUMBER() OVER
        (
            PARTITION BY release_year
            ORDER BY popularity DESC
        ) AS rn
    FROM tracks
)

SELECT *
FROM ranked_tracks
WHERE rn = 1;