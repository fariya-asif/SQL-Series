-- string fuction--
select length ('sky fall');

select first_name, length (first_name)
from employee_demographics
order by 2
;

select upper ('sky');
select lower('SKY');

select first_name, upper (first_name) 
from employee_demographics
;

select first_name,
left (first_name,4),
right(first_name,4),
substring(first_name,2),
birth_date ,
substring(birth_date,6,2) as 'month_date'
from employee_demographics;

-- replace
select first_name, replace (first_name, 'a','s')
from employee_demographics;

-- locate --
select locate ('r','fariya');

select first_name, locate ('n',first_name)
from employee_demographics
order by first_name 
;

select first_name, last_name,
concat (first_name, '  ', last_name) as Full_name 
from employee_demographics ;
