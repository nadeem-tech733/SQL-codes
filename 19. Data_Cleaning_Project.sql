-- Data Cleaning

select *
from layoffs;
-- To clean the data we have the following steps
-- step 1. Remove duplicates
-- step 2. Standarided data
-- step 3. null or blank values
-- step 4. Remove any row or coloumns unnecessary.

create table layoff_newtable
like layoffs;

select * from layoff_newtable;

INSERT layoff_newtable
select * from layoffs;

-- step 1 To find duplicates insert row_num
select *,
row_number() OVER( 
PARTITION BY company, industry, total_laid_off, percentage_laid_off, 'date') as row_num
from layoff_newtable;

with duplicate_cte as
(
select *,
row_number() OVER( 
PARTITION BY company, location, industry, total_laid_off, percentage_laid_off, 'date', stage, country, funds_raised_millions) as row_num
from layoff_newtable
)
select *
from duplicate_cte
where row_num > 1;

select * 
from layoff_newtable;

-- Delete duplicate rows

WITH DELETE_CTE AS 
(
SELECT *,
ROW_NUMBER() OVER (
			PARTITION BY company, location, industry, total_laid_off,percentage_laid_off,`date`, stage, country, funds_raised_millions
			      ) AS row_num
	FROM layoff_newtable
) 
Delete  from delete_cte
	where row_num > 1 ;

-- Lets add a coloumn name row_num

ALTER TABLE world_layoff_project.layoff_newtable ADD row_num INT;


SELECT *
FROM layoff_newtable;
;

-- Lets crete a new table 

CREATE TABLE `world_layoff_project`.`layoffs_staging2` (
`company` text,
`location`text,
`industry`text,
`total_laid_off` INT,
`percentage_laid_off` text,
`date` text,
`stage`text,
`country` text,
`funds_raised_millions` int,
row_num INT
);

INSERT INTO `world_layoff_project`.`layoffs_staging2`
(`company`,
`location`,
`industry`,
`total_laid_off`,
`percentage_laid_off`,
`date`,
`stage`,
`country`,
`funds_raised_millions`,
`row_num`)
SELECT `company`,
`location`,
`industry`,
`total_laid_off`,
`percentage_laid_off`,
`date`,
`stage`,
`country`,
`funds_raised_millions`,
		ROW_NUMBER() OVER (
			PARTITION BY company, location, industry, total_laid_off,percentage_laid_off,`date`, stage, country, funds_raised_millions
			) AS row_num
	FROM 
		world_layoff_project.layoff_newtable;

-- now that we have this we can delete rows were row_num is greater than 2
-- First set the safe mode = 0
SET SQL_SAFE_UPDATES = 0;

DELETE 
FROM layoffs_staging2
WHERE row_num > 1;

select *
from layoffs_staging2;

-- step Standarided the data

select company, trim(company)
from layoffs_staging2;

update layoffs_staging2
set  company = trim(company);

select company, trim(company)
from layoffs_staging2;

-- To check industry coloumn
select distinct industry 
from layoffs_staging2;


select *
from layoffs_staging2
where industry like 'crypto%';

-- standardized the industry column 

 update layoffs_staging2
set industry = 'Crypto'
where industry like 'Crypto%';



SELECT DISTINCT country
FROM layoffs_staging2
ORDER BY country;

UPDATE layoffs_staging2
SET country = TRIM(TRAILING '.' FROM country);

-- now if we run this again it is fixed
SELECT DISTINCT country
FROM layoffs_staging2
ORDER BY country;


-- we can use str to date to update this field
UPDATE layoffs_staging2
SET `date` = STR_TO_DATE(`date`, '%m/%d/%Y');

-- now we can convert the data type properly
ALTER TABLE layoffs_staging2
MODIFY COLUMN `date` DATE;


SELECT *
FROM world_layoff_project.layoffs_staging2;

-- to reomove the Null values

SELECT total_laid_off
FROM world_layoff_project.layoffs_staging2
where total_laid_off is NULL;

SELECT *
FROM world_layoffs.layoffs_staging2
WHERE total_laid_off IS NULL;


SELECT *
FROM layoffs_staging2
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;

-- Delete Useless data we can't really use
DELETE FROM layoffs_staging2
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;

DELETE FROM layoffs_staging2
WHERE total_laid_off IS NULL
or  percentage_laid_off IS NULL;



SELECT industry
FROM layoffs_staging2
where industry = ' '
or industry = ' ';

ALTER TABLE layoffs_staging2
DROP COLUMN row_num;


SELECT * 
FROM layoffs_staging2;


-- Remove null from column stage and funds_raise_millions

DELETE FROM layoffs_staging2
WHERE stage IS NULL
or  funds_raised_millions IS NULL;

SELECT * 
FROM layoffs_staging2;

select *
from layoffs_staging2
where  industry = '';

-- now delete these two empty space

Delete
from layoffs_staging2
where  industry = '';

-- check
SELECT * 
FROM layoffs_staging2;

-- That the end. The data is cleaned, Normalized.