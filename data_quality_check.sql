--Duplicate Record validation

SELECT COUNT(*) - COUNT(DISTINCT id)
AS duplicate_track_ids
FROM tracks;


/*
SELECT COUNT(*) - COUNT(DISTINCT id)
AS duplicate_artist_ids
FROM artists;
*/
--Primary Key Uniqueness

/*
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT id) AS distinct_ids
FROM tracks;
*/
/*
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT id) AS distinct_ids
FROM artists;
*/

--Null Value validation
/*
SELECT
    SUM(CASE WHEN id IS NULL THEN 1 ELSE 0 END) AS id_nulls,
    SUM(CASE WHEN name IS NULL THEN 1 ELSE 0 END) AS name_nulls,
    SUM(CASE WHEN popularity IS NULL THEN 1 ELSE 0 END) AS popularity_nulls,
	SUM(CASE WHEN duration_ms IS NULL THEN 1 ELSE 0 END) AS duration_ms_nulls,
	SUM(CASE WHEN explicit IS NULL THEN 1 ELSE 0 END) AS explicit_nulls,
	SUM(CASE WHEN artists IS NULL THEN 1 ELSE 0 END) AS artists_nulls,
	SUM(CASE WHEN id_artists IS NULL THEN 1 ELSE 0 END) AS id_artists_nulls,
	SUM(CASE WHEN release_date IS NULL THEN 1 ELSE 0 END) AS release_date_nulls,
	SUM(CASE WHEN danceability IS NULL THEN 1 ELSE 0 END) AS danceability_nulls,
	SUM(CASE WHEN energy IS NULL THEN 1 ELSE 0 END) AS energy_nulls,
	SUM(CASE WHEN key IS NULL THEN 1 ELSE 0 END) AS key_nulls,
	SUM(CASE WHEN loudness IS NULL THEN 1 ELSE 0 END) AS loudness_nulls,
	SUM(CASE WHEN mode IS NULL THEN 1 ELSE 0 END) AS mode_nulls,
	SUM(CASE WHEN speechiness IS NULL THEN 1 ELSE 0 END) AS speechiness_nulls,
	SUM(CASE WHEN acousticness IS NULL THEN 1 ELSE 0 END) AS acousticness_nulls,
	SUM(CASE WHEN instrumentalness IS NULL THEN 1 ELSE 0 END) AS instrumentalness_nulls,
	SUM(CASE WHEN valence IS NULL THEN 1 ELSE 0 END) AS valence_nulls,
	SUM(CASE WHEN tempo IS NULL THEN 1 ELSE 0 END) AS tempo_nulls,
	SUM(CASE WHEN time_signature IS NULL THEN 1 ELSE 0 END) AS time_signature_nulls,
	SUM(CASE WHEN release_year IS NULL THEN 1 ELSE 0 END) AS release_year_nulls,
	SUM(CASE WHEN release_month IS NULL THEN 1 ELSE 0 END) AS release_month_nulls,
	SUM(CASE WHEN duration_minutes IS NULL THEN 1 ELSE 0 END) AS duration_minutes_nulls
FROM tracks;
*/
/*
SELECT
    SUM(CASE WHEN id IS NULL THEN 1 ELSE 0 END) AS id_nulls,
    SUM(CASE WHEN followers IS NULL THEN 1 ELSE 0 END) AS followers_nulls,
    SUM(CASE WHEN genres IS NULL THEN 1 ELSE 0 END) AS genres_nulls,
    SUM(CASE WHEN name IS NULL THEN 1 ELSE 0 END) AS name_nulls,
    SUM(CASE WHEN popularity IS NULL THEN 1 ELSE 0 END) AS popularity_nulls
FROM artists;
*/

--RowCountValidation
/*
SELECT COUNT(*) AS row_count
FROM tracks;
*/

/*
SELECT COUNT(*) AS row_count
FROM artists;
*/