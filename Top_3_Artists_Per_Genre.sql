--Top 3 Artists Per Genre

WITH ranked_artists AS
(
    SELECT
        genres,
        name,
        popularity,
        ROW_NUMBER() OVER
        (
            PARTITION BY genres
            ORDER BY popularity DESC
        ) AS rn
    FROM artists a
)

SELECT *
FROM ranked_artists
WHERE rn <= 3;