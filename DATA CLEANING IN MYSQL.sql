select * from world_layoffs.layoffs;

# creating staging table to work on
create table world_layoffs.layoffs_staging like world_layoffs.layoffs;
insert world_layoffs.layoffs_staging
select * from world_layoffs.layoffs;

select * from world_layoffs.layoffs_staging;

# step 1: Remove duplicates if any

select * ,
row_number() over(partition by company, location, industry,
total_laid_off,percentage_laid_off,'date', stage, country, funds_raised_millions) as row_num
from world_layoffs.layoffs_staging;

with duplicate_cte as 
(select * ,
row_number() over(partition by company, location, industry,
total_laid_off, percentage_laid_off,'date', stage, country, funds_raised_millions) as row_num
from world_layoffs.layoffs_staging)
select * from duplicate_cte 
where row_num > 1;

CREATE TABLE `layoffs_staging2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  row_num int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

insert into world_layoffs.layoffs_staging2
select * ,
row_number() over(partition by company, location, industry,
total_laid_off, percentage_laid_off,'date', stage, country, funds_raised_millions) as row_num
from world_layoffs.layoffs_staging;

select * from world_layoffs.layoffs_staging2;

delete from world_layoffs.layoffs_staging2
where row_num>1;

# Standardizing data

select company,trim(company)
from world_layoffs.layoffs_staging2;

update world_layoffs.layoffs_staging2
set company = trim(company);

select Distinct industry
from world_layoffs.layoffs_staging2
order by 1;

update world_layoffs.layoffs_staging2
set industry='crypto'
where industry like 'crypto%';

select Distinct country
from world_layoffs.layoffs_staging2
order by 1;

select distinct country, trim(trailing '.' from country)
from world_layoffs.layoffs_staging2
order by 1;

update world_layoffs.layoffs_staging2
set country= trim(trailing '.' from country)
where country like 'united states%';

select date, str_to_date (date, '%m/%d/%Y')
from world_layoffs.layoffs_staging2;

update world_layoffs.layoffs_staging2
set date = str_to_date (date, '%m/%d/%Y');

# Remove blank values/nulls

select *
from world_layoffs.layoffs_staging2
where industry is null or industry='';

select *
from world_layoffs.layoffs_staging2
where company = 'Airbnb';

update world_layoffs.layoffs_staging2
set industry = null
where industry = '';

select*
from world_layoffs.layoffs_staging2 I1
join world_layoffs.layoffs_staging2 I2
on I1.company = I2.company
where I1.industry is null 
and I2.industry is not null;

update world_layoffs.layoffs_staging2 I1
  join world_layoffs.layoffs_staging2 I2
  on I1.company = I2.company
set I1.industry = I2.industry
where I1.industry is null 
  and I2.industry is not null;
  
select *
from world_layoffs.layoffs_staging2
where industry is null or industry='';

select *
from world_layoffs.layoffs_staging2
where company like 'bally%';

# Remove unnecessary columns & Rows

select*
from world_layoffs.layoffs_staging2
where total_laid_off is null and percentage_laid_off is null;

Delete
from world_layoffs.layoffs_staging2
where total_laid_off is null and percentage_laid_off is null;


Alter table world_layoffs.layoffs_staging2
drop column row_num;

select*
from world_layoffs.layoffs_staging2;