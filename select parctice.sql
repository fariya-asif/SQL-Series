select *
from employee_demographics ;

select first_name,
age,
last_name
from employee_demographics ;


SELECT distinct first_name, gender
from parks_and_recreation.employee_demographics ;

select first_name,
age,
 (age+10) * 10,
last_name
from employee_demographics;

select employee_id,
salary 
from employee_salary ;