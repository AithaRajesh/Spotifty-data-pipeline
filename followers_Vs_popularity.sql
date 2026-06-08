--Categorizing artists based on followers and popularity


SELECT
    CASE 
        WHEN followers = 0 AND popularity = 0 THEN 'Both Zero'
        WHEN followers = 0 AND popularity > 0 THEN 'Popularity Only'
        WHEN followers > 0 AND popularity = 0 THEN 'Followers Only'
        ELSE 'Both Available'
    END AS category,
    COUNT(*) AS artist_count

FROM artists

GROUP BY category;