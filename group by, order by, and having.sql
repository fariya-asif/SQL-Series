#--GROUP BY CLAUSE --#
select*
from employee_demographics;

select gender, avg(age),max(age),min(age),count(age)
from employee_demographics
group by gender;
  
  #--order By--#
  
  select *
  from employee_salary
  order by  first_name, salary asc
  ;
  
select salary , max(salary),avg(salary)
from employee_salary
group by salary 
;
#--having (filtering)vs where--#

select occupation,avg(salary)
from employee_salary
where occupation like '%manager%'
group by occupation
having avg(salary) < 75000;

select first_name,avg(age)
from employee_demographics
where first_name like 'A%'
group by first_name
having avg (age) <30
;

