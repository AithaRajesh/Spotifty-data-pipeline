CREATE TABLE "artists" (
	"id"	TEXT,
	"followers"	INTEGER,
	"genres"	TEXT,
	"name"	TEXT,
	"popularity"	INTEGER
);


CREATE TABLE "tracks" (
	"id"	TEXT,
	"name"	TEXT,
	"popularity"	INTEGER,
	"duration_ms"	INTEGER,
	"explicit"	INTEGER,
	"artists"	TEXT,
	"id_artists"	TEXT,
	"release_date"	TIMESTAMP,
	"danceability"	REAL,
	"energy"	REAL,
	"key"	INTEGER,
	"loudness"	REAL,
	"mode"	INTEGER,
	"speechiness"	REAL,
	"acousticness"	REAL,
	"instrumentalness"	REAL,
	"liveness"	REAL,
	"valence"	REAL,
	"tempo"	REAL,
	"time_signature"	INTEGER,
	"release_year"	INTEGER,
	"release_month"	INTEGER,
	"duration_minutes"	REAL
);