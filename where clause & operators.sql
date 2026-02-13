---- where clause

select*
from employee_salary
where first_name = 'tom'
;


select*
from employee_salary
where salary <= 50000
;

select*
from employee_demographics
where gender = 'female'
;

select*
from employee_demographics
where gender != 'female'
;

select*
from employee_demographics
where birth_date <= '1985-01-01';

#--AND  OR  NOT -- LOGICAL OPERATORS
select*
from employee_demographics
where birth_date < '1986-01-01'
and gender = 'male';


select*
from employee_demographics
where birth_date < '1986-01-01'
or gender = 'male';


select*
from employee_demographics
where (first_name='tom' and age=36) or age<50;

#--Like CLuase--#
#--%(anything)--_(specific value)--#
select*
from employee_demographics
where first_name like'to%' ;

select*
from employee_demographics
where first_name like'a%' ;
 
select*
from employee_demographics
where birth_date like '1989%' ;
