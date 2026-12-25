
-- =========================================
-- NETFLIX DATA CLEANING AND ANALYSIS
-- Database: kaggle_practice
-- Table: netflix_cleaned
-- Records: 100
-- =========================================

USE kaggle_practice;

-- 1. Total records
SELECT COUNT(*) AS total_records
FROM netflix_cleaned;

-- 2. Movies vs TV Shows
SELECT type, COUNT(*) AS total_titles
FROM netflix_cleaned
GROUP BY type;

-- 3. Content ratings
SELECT rating, COUNT(*) AS total_titles
FROM netflix_cleaned
GROUP BY rating
ORDER BY total_titles DESC;

-- 4. Ratings by content type
SELECT type, rating, COUNT(*) AS total_titles
FROM netflix_cleaned
GROUP BY type, rating
ORDER BY type, total_titles DESC;

-- 5. Top release years
SELECT release_year, COUNT(*) AS total_titles
FROM netflix_cleaned
GROUP BY release_year
ORDER BY total_titles DESC
LIMIT 10;

-- 6. Average movie duration
SELECT ROUND(
    AVG(CAST(REPLACE(duration, ' min', '') AS UNSIGNED)), 2
) AS average_movie_duration
FROM netflix_cleaned
WHERE type = 'Movie';

-- 7. Average TV Show seasons
SELECT ROUND(
    AVG(CAST(
        REPLACE(REPLACE(duration, ' Seasons', ''), ' Season', '')
        AS UNSIGNED
    )), 2
) AS average_seasons
FROM netflix_cleaned
WHERE type = 'TV Show';

-- 8. Top 10 country entries
SELECT country, COUNT(*) AS total_titles
FROM netflix_cleaned
WHERE country != 'Not Available'
GROUP BY country
ORDER BY total_titles DESC
LIMIT 10;

-- 9. Content added by year
SELECT YEAR(date_added) AS year_added,
       COUNT(*) AS total_titles
FROM netflix_cleaned
GROUP BY YEAR(date_added)
ORDER BY year_added;

-- 10. Duplicate show IDs
SELECT show_id, COUNT(*) AS duplicate_count
FROM netflix_cleaned
GROUP BY show_id
HAVING COUNT(*) > 1;
