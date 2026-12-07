select * from layoffs;

-- 1. removing duplicates from the data
-- 2. standardize data
-- 3. handle null and blank values
-- 4. remove unnecessary rows and columns

create table layoff_staging
like layoffs;

select * from layoff_staging2
where row_num > 1;

insert layoff_staging
select * from layoffs;

with cte_dup as (select *,
row_number() over(
partition by company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions
) as row_num from layoff_staging)
select * from cte_dup
where row_num > 1;

CREATE TABLE `layoff_staging2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
insert into layoff_staging2 select *,
row_number() over(
partition by company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions
) as row_num from layoff_staging;

delete from layoff_staging2
where row_num > 1;

SET SQL_SAFE_UPDATES = 0;


select * from layoff_staging2;

-- nowstandardizing data

select distinct company, trim(company) from layoff_staging2;

update layoff_staging2
set company = trim(company);


select distinct industry 
from layoff_staging2
order by 1;


select * from layoff_staging2
where industry like 'crypto%';

update layoff_staging2
set industry = 'Crypto'
where industry like 'crypto%';

select distinct location from layoff_staging2
order by 1;

select distinct trim(trailing '.' from country) from layoff_staging2
order by 1;

update layoff_staging2
set country = trim(trailing '.' from country)
where country like 'united states%';


select distinct country from layoff_staging2
order by layoff_staging21 ;

select `date` ,
str_to_date(`date`,'%m/%d/%Y')
from layoff_staging2;

update layoff_staging2
set `date`= str_to_date(`date`,'%m/%d/%Y');

select `date`
from layoff_staging2;

-- changing date datatype
alter table layoff_staging2
modify column `date` date;


select * from layoff_staging2
where total_laid_off is null
and percentage_laid_off is null;

select *
 from layoff_staging2
 where industry is null or industry = '';

select * from layoff_staging2
where company = 'Airbnb';

update layoff_staging2
set industry = null
where industry = '';

select t1.industry, t2.industry from 
layoff_staging2 as t1
join layoff_staging2 as t2
	on t1.company = t2.company
where (t1.industry is null or t1.industry = '') and t2.industry is not null;

update layoff_staging2 as t1
join layoff_staging2 as t2
	on t1.company = t2.company
    set t1.industry = t2.industry
where t1.industry is null  and t2.industry is not null;


select * from layoff_staging2;

select * from layoff_staging2
where total_laid_off is null
and percentage_laid_off is null;

delete from layoff_staging2
where total_laid_off is null
and percentage_laid_off is null;

select * from layoff_staging2;

alter table layoff_staging2
drop column row_num;






















