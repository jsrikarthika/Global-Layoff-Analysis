
-- GLOBAL LAYOFF DATA CLEANING
-- Database: global_layoffs
-- Table: layoffs_staging

USE global_layoffs;

-- 1. Create staging table
-- Already executed in MySQL Workbench.
-- CREATE TABLE layoffs_staging LIKE layoffs;
-- INSERT INTO layoffs_staging SELECT * FROM layoffs;


-- 2. Check for duplicate records
WITH duplicate_check AS
(
    SELECT *,
           ROW_NUMBER() OVER (
               PARTITION BY company, location, total_laid_off,
                            date, percentage_laid_off, industry,
                            source, stage, funds_raised,
                            country, date_added
               ORDER BY company
           ) AS row_num
    FROM layoffs_staging
)
SELECT *
FROM duplicate_check
WHERE row_num > 1;


-- 3. Remove extra spaces from company names
UPDATE layoffs_staging
SET company = TRIM(company)
WHERE company <> TRIM(company)
AND company IS NOT NULL
LIMIT 16;


-- 4. Standardize missing location values
UPDATE layoffs_staging
SET location = NULL
WHERE location = ''
LIMIT 1;


-- 5. Standardize missing industry values
UPDATE layoffs_staging
SET industry = NULL
WHERE industry = ''
LIMIT 2;


-- 6. Standardize missing source values
UPDATE layoffs_staging
SET source = NULL
WHERE source = ''
LIMIT 3;


-- 7. Standardize missing stage values
UPDATE layoffs_staging
SET stage = NULL
WHERE stage = ''
LIMIT 8;


-- 8. Correct known country values
UPDATE layoffs_staging
SET country = 'Canada'
WHERE company = 'Ludia'
LIMIT 1;

UPDATE layoffs_staging
SET country = 'Germany'
WHERE company = 'Fit Analytics'
LIMIT 1;


-- 9. Convert date column to DATE
-- Already executed in MySQL Workbench.
-- UPDATE layoffs_staging
-- SET date = STR_TO_DATE(date, '%m/%d/%Y')
-- WHERE date IS NOT NULL
-- LIMIT 4675;

-- ALTER TABLE layoffs_staging
-- MODIFY COLUMN `date` DATE;


-- 10. Convert total_laid_off to INT
-- Empty strings were changed to NULL before conversion.
-- ALTER TABLE layoffs_staging
-- MODIFY COLUMN total_laid_off INT;


-- 11. Convert percentage_laid_off to DECIMAL
-- Empty strings were changed to NULL before conversion.
-- ALTER TABLE layoffs_staging
-- MODIFY COLUMN percentage_laid_off DECIMAL(5,3);


-- 12. Convert funds_raised to DECIMAL
-- Empty strings were changed to NULL before conversion.
-- ALTER TABLE layoffs_staging
-- MODIFY COLUMN funds_raised DECIMAL(15,2);


-- 13. Final verification
SELECT
    SUM(company IS NULL OR TRIM(company) = '') AS missing_company,
    SUM(location IS NULL OR TRIM(location) = '') AS missing_location,
    SUM(total_laid_off IS NULL) AS missing_total_laid_off,
    SUM(date IS NULL) AS missing_date,
    SUM(percentage_laid_off IS NULL) AS missing_percentage,
    SUM(industry IS NULL OR TRIM(industry) = '') AS missing_industry,
    SUM(source IS NULL OR TRIM(source) = '') AS missing_source,
    SUM(stage IS NULL OR TRIM(stage) = '') AS missing_stage,
    SUM(funds_raised IS NULL) AS missing_funds_raised,
    SUM(country IS NULL OR TRIM(country) = '') AS missing_country,
    SUM(date_added IS NULL OR TRIM(date_added) = '') AS missing_date_added
FROM layoffs_staging;
