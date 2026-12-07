# MySQL Layoffs Data Cleaning Project

## About the Project

This project focuses on cleaning and preparing a real-world layoffs dataset using MySQL.

The main objective was to identify and fix data quality issues, remove duplicate records, standardize inconsistent values, handle missing data, and prepare the dataset for further analysis.

## Tools & Technologies

- MySQL
- MySQL Workbench
- SQL

## Dataset

The dataset contains information about company layoffs, including:

- Company
- Location
- Industry
- Total Laid Off
- Percentage Laid Off
- Date
- Company Stage
- Country
- Funds Raised (Millions)

## Data Cleaning Process

### 1. Removing Duplicates

- Created staging tables to preserve the original dataset.
- Used ROW_NUMBER() with PARTITION BY to identify duplicate records.
- Removed duplicate records from the staging table.

### 2. Standardizing Data

- Removed unwanted whitespace using TRIM().
- Standardized inconsistent industry values (Crypto).
- Cleaned country names by removing trailing punctuation.
- Converted date values from TEXT to DATE using STR_TO_DATE().

### 3. Handling NULL Values

- Identified missing and blank industry values.
- Converted blank industry values into NULL.
- Used self-joins to populate missing industry values using matching company records.
- Removed records where both total_laid_off and percentage_laid_off were NULL.

### 4. Final Cleanup

- Removed the temporary row_num column.
- Verified the cleaned dataset.

## SQL Concepts Used

- Common Table Expressions (CTEs)
- Window Functions (ROW_NUMBER)
- Self Joins
- CREATE TABLE
- INSERT INTO
- UPDATE and DELETE
- ALTER TABLE
- TRIM and STR_TO_DATE
- GROUP BY and HAVING
- NULL Handling

## Repository Structure

```text
mysql-layoffs-data-cleaning/
│
├── Dataset/
│   └── layoffs.csv
│
├── SQL/
│   └── data_cleaning.sql
│
├── Screenshots/
│   ├── original_data.png
│   ├── duplicate_removal.png
│   ├── data_standardization.png
│   └── cleaned_data.png
│
└── README.md
```

## Project Outcome

Successfully cleaned and transformed the original layoffs dataset into a more consistent and structured format using MySQL.

This project helped strengthen my practical SQL skills and understanding of real-world data cleaning operations.
