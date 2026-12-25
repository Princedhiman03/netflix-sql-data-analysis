# Netflix Data Cleaning and Exploratory Data Analysis Using SQL

## Project Overview
This project focuses on cleaning and analysing a Netflix Movies and TV Shows dataset using MySQL. The objective is to identify content distribution, ratings, release trends, movie durations, TV show seasons, and country-wise content distribution.

## Tools Used
- MySQL
- MySQL Workbench
- Kaggle Dataset
- SQL

## Dataset
- Source: Kaggle – Netflix Movies and TV Shows
- Records analysed: 100
- Table: `netflix_cleaned`

**Note:** This project uses a 100-record sample, not the complete Netflix dataset.

## Data Cleaning
The following cleaning operations were performed:
- Identified missing and empty values.
- Replaced missing director, country, and cast values with `Not Available`.
- Converted `date_added` from text into the DATE data type.
- Checked for duplicate show IDs.
- Validated important columns for missing values.

## SQL Analysis
The project includes:
1. Movies vs TV Shows distribution.
2. Most common content ratings.
3. Ratings by content type.
4. Titles by release year.
5. Average movie duration.
6. Average TV show seasons.
7. Country-wise content distribution.
8. Netflix content additions by year.
9. Duplicate ID verification.

## Key Findings

| Analysis | Result |
|---|---|
| Total records | 100 |
| Movies | 55 (55%) |
| TV Shows | 45 (45%) |
| Most common rating | TV-MA (32 titles) |
| Most common movie rating | TV-PG (12 titles) |
| Most common TV Show rating | TV-MA (22 titles) |
| Most common release year | 2021 (53 titles) |
| Average movie duration | 100.73 minutes |
| Average TV Show seasons | 2.36 |
| Most frequent country entry | United States (17 titles) |
| Content added in 2021 | 100 titles |

## Limitations
- The analysis is based on only 100 records.
- Missing values were replaced with placeholders, not recovered.
- Country and genre fields may contain multiple comma-separated values. Counts represent complete field entries, not individual countries or genres.
- Findings should not be generalised to the complete Netflix catalogue.

## Project Files
- `netflix_cleaned.csv` – Cleaned dataset.
- `netflix_analysis.sql` – SQL analysis queries.
- `README.md` – Project documentation.

## Conclusion
This project provided practical experience in SQL-based data cleaning, data validation, aggregation, grouping, filtering, and exploratory data analysis using MySQL.

It is an initial project in my learning journey towards Cloud Data Engineering.
