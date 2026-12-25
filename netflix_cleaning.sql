
-- =========================================
-- NETFLIX DATA CLEANING
-- Database: kaggle_practice
-- Source table: netflix_raw
-- Output table: netflix_cleaned
-- =========================================

USE kaggle_practice;

-- 1. Create a working copy
CREATE TABLE netflix_cleaned AS
SELECT * FROM netflix_raw;

-- 2. Check total records
SELECT COUNT(*) AS total_records
FROM netflix_cleaned;

-- 3. Replace missing director values
UPDATE netflix_cleaned
SET director = 'Not Available'
WHERE director IS NULL OR TRIM(director) = '';

-- 4. Replace missing country values
UPDATE netflix_cleaned
SET country = 'Not Available'
WHERE country IS NULL OR TRIM(country) = '';

-- 5. Replace missing cast values
UPDATE netflix_cleaned
SET cast = 'Not Available'
WHERE cast IS NULL OR TRIM(cast) = '';

-- 6. Convert date_added text to DATE
ALTER TABLE netflix_cleaned
ADD COLUMN date_added_new DATE;

UPDATE netflix_cleaned
SET date_added_new =
    STR_TO_DATE(date_added, '%M %d, %Y');

-- 7. Verify date conversion
SELECT COUNT(*) AS invalid_dates
FROM netflix_cleaned
WHERE date_added IS NOT NULL
  AND TRIM(date_added) != ''
  AND date_added_new IS NULL;

-- 8. Replace old date column
ALTER TABLE netflix_cleaned
DROP COLUMN date_added;

ALTER TABLE netflix_cleaned
RENAME COLUMN date_added_new TO date_added;

-- 9. Check duplicate show IDs
SELECT show_id, COUNT(*) AS duplicate_count
FROM netflix_cleaned
GROUP BY show_id
HAVING COUNT(*) > 1;

-- 10. Final record count
SELECT COUNT(*) AS final_records
FROM netflix_cleaned;
