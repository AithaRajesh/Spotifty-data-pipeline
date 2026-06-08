--Artists who has followers more than the average

SELECT name, followers FROM artists WHERE followers > (SELECT AVG(followers) FROM artists) ORDER BY followers DESC;