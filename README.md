Spotify Data Pipeline Project

Project Overview

This project builds an end-to-end data pipeline using Python, PySpark, and SQL on the Spotify Tracks Dataset (1921-2020).

The pipeline performs:

Data ingestion
Data cleaning
Data transformation
Data quality validation
Storage in SQLite database
Analytical SQL reporting

Dataset:
https://www.kaggle.com/datasets/yamaerenay/spotify-dataset-19212020-600k-tracks

Setup Instructions:

Clone Repository:

git clone <repo_url>

Install Dependencies:

pip install -r requirements.txt

Run Notebook:

jupyter notebook

Open:

notebooks/Spotify_ETL_Main.ipynb

Design Decisions

Chose pandas for scalable data processing and transformation.
Chose SQLite3 for lightweight local analytics and SQL validation.

Assumptions
In the release_date column date values were in the form of 'YYYY', 'YYYY-MM', 'DD-MM-YYYY'. Using excel, applied custom filter on release_date column(contains = 01). No values were found for 01 in date and month positions. Assumed 01 for missing date and month values for reporting purposes.


Data Profiling Steps

Performed the following:
Performed inspection on the data and identified missing data, data inconsistencies and duplicates values by applying a variety of pandas function like info(), dtypes, len(), nunique(), value_counts(), sum(), count(), isna(), duplicates()


Data Cleaning and Data Transformation Steps

Performed the following:

Artists:
Replaced 11 null values in followers column by replacing with zero.
Replaced 3 missing values in name column by replacing with Unknown Artist Name.
Pandas picked wrong data type for followers columns, hence changed the data type of followers column from float to integer.
Replaced empty square brackets with 'Unknown' only for reporting purposes as these can treated as valid values.
Column genres is stored as text strings representing Python lists (e.g., '"['Artist A', 'Artist B']"').Utilized Python's 'ast.literal_eval' to safely evaluate and parse these strings back into actual executable Python lists.

Tracks:
Replaced 71 missing values in name column by replacing with Unknowm Track Name since all the name values belong to single id_artists.
A custom parsing pipeline ('standardize_date') was built to handle these edge cases:
Year Only ('YYYY'): Appends '-01-01 to assume the first day of that year.
Year & Month ('YYYY-MM'): Appends '-01' to assume the first day of that month.
Full Date ('DD-MM-YYYY'): Parsed directly using Pandas 'dayfirst=True' configuration.
Corrupted Data: Any unparseable strings are safely converted to 'NaT' (Not a Time) values instead of breaking the script.
Year and month columns were extracted from release_date column.
Converted millisecond values into minutes and rounded off to 2 decimal places.
Columns like 'artists' and 'id_artists' are stored as text strings representing Python lists (e.g., '"['Artist A', 'Artist B']"').Utilized Python's 'ast.literal_eval' to safely evaluate and parse these strings back into actual executable Python lists.
Because songs can have multiple contributing artists, the 'artists' and 'id_artists' columns contain lists of values. To perform per-artist calculations, used explode method. This un-nests the lists and duplicates the track data for each individual artist row.

Data Quality Checks

Implemented checks for:

Duplicate IDs
Null values
Record count validation



Storage

Processed datasets stored in:

SQLite Database



Analytical Queries

Artists:
Top 10 most popular artists
Top 10 artists by followers
Average_followers aggregation
Artists who has followers more than the average
Count of artists who has followers more than the average
Artists with zero followers
Artists with zero popularity
Categorizing artists based on followers and popularity
Most Followed Artist in Each Genre
Genres Having Above Average Popularity
Top 3 Artists Per Genre
Top 10 Genres by Number of Artists


Tracks:
Top 10 most popular tracks
Longest Tracks
Explicit vs Non-Explicit Songs
Number of Tracks Released Per Year and Average Popularity by Release Year
Most Productive artists
Most Danceable Songs
Finding Top Track of Every Year
Are Explicit Songs More Popular
Evolution of Danceability Over Time
Correlation Analysis
Top 3 Songs Per Artist


