
-- GLOBAL LAYOFF DATA ANALYSIS
-- Exploratory Data Analysis (EDA)

USE global_layoffs;


-- 1. Overall data overview
SELECT
    COUNT(*) AS total_records,
    MAX(total_laid_off) AS maximum_layoffs,
    MAX(percentage_laid_off) AS highest_layoff_percentage,
    MIN(date) AS first_layoff_date,
    MAX(date) AS latest_layoff_date
FROM layoffs_staging;


-- 2. Companies with the highest total layoffs

SELECT
    company,
    SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging
GROUP BY company
ORDER BY total_layoffs DESC
LIMIT 10;


-- 3. Total layoffs by industry

SELECT
    industry,
    SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging
GROUP BY industry
ORDER BY total_layoffs DESC;


-- 4. Total layoffs by country

SELECT
    country,
    SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging
GROUP BY country
ORDER BY total_layoffs DESC
LIMIT 10;


-- 5. Total layoffs by year

SELECT
    YEAR(date) AS year,
    SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging
GROUP BY YEAR(date)
ORDER BY year;


-- 6. Total layoffs by month

SELECT
    MONTH(date) AS month_number,
    MONTHNAME(date) AS month_name,
    SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging
GROUP BY month_number, month_name
ORDER BY total_layoffs DESC;


-- 7. Rolling total of layoffs by month

WITH monthly_layoffs AS
(
    SELECT
        DATE_FORMAT(date, '%Y-%m') AS month,
        SUM(total_laid_off) AS total_layoffs
    FROM layoffs_staging
    WHERE date IS NOT NULL
    GROUP BY DATE_FORMAT(date, '%Y-%m')
)

SELECT
    month,
    total_layoffs,
    SUM(total_layoffs) OVER (
        ORDER BY month
    ) AS rolling_total
FROM monthly_layoffs
ORDER BY month;


-- 8. Top 5 companies with the highest layoffs each year

WITH yearly_company_layoffs AS
(
    SELECT
        YEAR(date) AS year,
        company,
        SUM(total_laid_off) AS total_layoffs
    FROM layoffs_staging
    WHERE date IS NOT NULL
    GROUP BY YEAR(date), company
),

company_ranking AS
(
    SELECT
        year,
        company,
        total_layoffs,
        DENSE_RANK() OVER (
            PARTITION BY year
            ORDER BY total_layoffs DESC
        ) AS ranking
    FROM yearly_company_layoffs
)

SELECT
    year,
    company,
    total_layoffs,
    ranking
FROM company_ranking
WHERE ranking <= 5
ORDER BY year, ranking;


-- 9. Total layoffs by company funding stage

SELECT
    stage,
    SUM(total_laid_off) AS total_layoffs,
    COUNT(DISTINCT company) AS total_companies
FROM layoffs_staging
GROUP BY stage
ORDER BY total_layoffs DESC;


-- 10. Companies with 100% layoffs

SELECT
    company,
    location,
    industry,
    total_laid_off,
    percentage_laid_off,
    date,
    country
FROM layoffs_staging
WHERE percentage_laid_off = 1
ORDER BY total_laid_off DESC;



-- 11. Total layoffs by quarter

SELECT
    YEAR(date) AS year,
    QUARTER(date) AS quarter,
    SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging
WHERE date IS NOT NULL
GROUP BY YEAR(date), QUARTER(date)
ORDER BY year, quarter;



-- 12. Overall layoff statistics

SELECT
    COUNT(DISTINCT company) AS total_companies,
    SUM(total_laid_off) AS total_reported_layoffs,
    AVG(total_laid_off) AS average_layoffs,
    COUNT(total_laid_off) AS records_with_layoff_numbers
FROM layoffs_staging;
