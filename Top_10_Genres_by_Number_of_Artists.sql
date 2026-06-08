--Top 10 Genres by Number of Artists


SELECT genres,
       COUNT(*) AS artist_count
FROM artists
GROUP BY genres
ORDER BY artist_count DESC
LIMIT 10;