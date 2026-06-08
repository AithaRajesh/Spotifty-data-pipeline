--Most Followed Artist in Each Genre


WITH ranked_artists AS
(
    SELECT
        genres,
        name,
        followers,
        ROW_NUMBER() OVER
        (
            PARTITION BY genres
            ORDER BY followers DESC
        ) AS rn
    FROM artists
)

SELECT *
FROM ranked_artists
WHERE rn = 1;