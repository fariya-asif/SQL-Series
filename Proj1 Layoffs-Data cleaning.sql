-- Data Cleaning 

-- Steps:
-- 1.Remove duplicate
-- 2.Standarise the data 
-- 3.Null values and Blanks
-- 4.Remove column or row if any


Select*
from layoffs;

-- Data Cleaning ---
create  table  layoffs_2 
select *
from layoffs;



select *,
row_number() over (partition by 
company,location,total_laid_off,`date`,percentage_laid_off,industry,`source`,stage,country,`date_added`) as row_num
from layoffs_2;
;

with duplicate_cte as 
(select *,
row_number() over (partition by 
company,location,total_laid_off,`date`,percentage_laid_off,industry,`source`,stage,country,`date_added`) as row_num
from layoffs_2
)
select *
from duplicate_cte 
where row_num > 1;

select *
from layoffs_2;

select distinct (country)
from layoffs_2
order by 1 ;

select location
from layoffs_2
where location like 'linz%'; 
-- no duplicates---
select country
from layoffs_2
where country like 'united arab%'
or country like 'UAE';
update layoffs_2
set country ='United Arab Emirates'
where country ='United Arab%';

select distinct (country)
from layoffs_2
order by 1 ;

select *
from layoffs_2;


select distinct (location)
from layoffs_2
order by 1 ;
-- Standarization--
select `date` ,trim (`date`)
from layoffs_2;

select `date`
from layoffs_2;
 
select `date`,
str_to_date(`date`,'%m/%d/%Y')
from  layoffs_2;
update layoffs_2
set `date`=str_to_date(`date`,'%m/%d/%Y');

select `date_added`,
str_to_date(`date_added`,'%m/%d/%Y')
from  layoffs_2;
update layoffs_2
set `date_added`=str_to_date(`date_added`,'%m/%d/%Y');

alter table layoffs_2
modify column `date`date;

alter table layoffs_2
modify column `date_added`date;


select *
from layoffs_2;

-- Remoivg Null and Blanks

select*
from layoffs_2;

select * 
from layoffs_2
where funds_raised = null

;
select*
from  layoffs_2
 where total_laid_off = null
and total_laid_off ='';

-- delete--
update layoffs_2
set percentage_laid_off = null
where percentage_laid_off =''
;
update layoffs_2
set funds_raised = null
where funds_raised =''
;
select distinct company
from layoffs_2
order by 1;

select*
from layoffs_2;