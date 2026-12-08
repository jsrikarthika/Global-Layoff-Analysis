# Global Layoff Data Cleaning & Exploratory Analysis

## Project Overview

This project focuses on cleaning and analyzing global company layoff data using **MySQL**. The goal is to identify layoff trends across companies, industries, countries, years, quarters, and funding stages.

The project demonstrates practical SQL skills, including data cleaning, aggregation, Common Table Expressions (CTEs), window functions, and exploratory data analysis.

## Dataset

- **Source:** [Kaggle – Layoffs 2022](https://www.kaggle.com/datasets/swaptr/layoffs-2022)
- **Original records:** 4,675
- **Unique companies:** 3,000
- **Database:** MySQL
- **Table analyzed:** `layoffs_staging`

## Tools & Technologies

- MySQL 8.0
- MySQL Workbench
- SQL

## Project Structure

```text
Global_Layoff_Analysis/
│
├── dataset/
│   └── layoffs.csv
│
├── sql/
│   ├── 01_create_database.sql
│   ├── 02_data_cleaning.sql
│   └── 03_exploratory_analysis.sql
│
└── README.md
```

## Data Cleaning

The following cleaning operations were performed:

- Created a staging table to preserve the original imported data.
- Checked for duplicate records.
- Removed unwanted whitespace from company names.
- Reviewed missing values in important columns.
- Standardized empty strings as `NULL`.
- Corrected verified missing country values.
- Converted date values into the `DATE` data type.
- Converted layoff counts into integer values.
- Converted percentage and funding values into appropriate decimal data types.

Unknown values were retained as `NULL` rather than being filled with assumptions.

## Exploratory Data Analysis

The analysis explored:

1. Overall dataset statistics.
2. Companies with the highest total layoffs.
3. Layoffs by industry.
4. Layoffs by country.
5. Yearly layoff trends.
6. Monthly layoff trends.
7. Rolling cumulative layoffs by month.
8. Top five companies by layoffs each year.
9. Layoffs by company funding stage.
10. Companies reporting 100% workforce layoffs.
11. Quarterly layoff trends.
12. Overall layoff statistics.

## Key Findings

- The dataset contains **4,675 records** covering 3,000 unique companies.
- The United States recorded the highest total reported layoffs among countries.
- Amazon recorded the highest total layoffs among companies in the dataset.
- 2023 had the highest yearly total of reported layoffs.
- Q1 2023 recorded the highest quarterly layoffs, with **167,674**.
- The Post-IPO funding stage recorded the highest total reported layoffs among funding stages.
- The dataset contains **947,449 reported layoffs** across records with available layoff counts.

## Skills Demonstrated

- SQL data cleaning
- Data type conversion
- Handling missing values
- Aggregate functions (`SUM`, `AVG`, `COUNT`)
- Grouping and sorting (`GROUP BY`, `ORDER BY`)
- Common Table Expressions (CTEs)
- Window functions (`DENSE_RANK`, `SUM() OVER`)
- Date functions
- Exploratory data analysis

## Limitations

- Some records do not contain layoff counts or percentages.
- Missing values were not guessed or artificially filled.
- The 2026 data only extends through November 11, 2026, so the final quarter is incomplete.
- The results represent the supplied dataset and should not be interpreted as a complete measure of all global layoffs.

## How to Run

1. Download or clone this repository.
2. Import `dataset/layoffs.csv` into MySQL Workbench.
3. Execute `01_create_database.sql`.
4. Execute the data cleaning operations in `02_data_cleaning.sql` on the staging table.
5. Execute `03_exploratory_analysis.sql` to explore the results.

**Note:** The cleaning script documents the operations performed during this project. If you have already completed the cleaning process, do not rerun previously executed data-changing statements on the same staging table without resetting it.

---

**Author:** Sri Karthika Jamalapurapu