--Count of artists who has followers more than the average

SELECT COUNT(*) AS total_artists FROM (SELECT name, followers FROM artists WHERE followers > (SELECT AVG(followers) FROM artists)) AS above_average_artists;