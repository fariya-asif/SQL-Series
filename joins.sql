#--joins--
select * 
from employee_demographics;

select *
from employee_salary;

select dem.age,occupation,gender
from employee_demographics as dem
inner join employee_salary as sal
on  dem.employee_id = sal.employee_id ;

#outer join 
select*
from employee_demographics as dem
left join employee_salary as sal
on  dem.employee_id = sal.employee_id ;

select*
from employee_demographics as dem
right join employee_salary as sal
on  dem.employee_id = sal.employee_id ;

#self join

select emp_1.employee_id as emp_santa,
emp_1.first_name as emp_f_name,
emp_1.last_name as emp_f_name,
emp_2.employee_id as emp_name,
emp_2.first_name as emp_fname,
emp_2.last_name as emp_lname
from employee_salary as emp_1
join employee_salary as emp_2
on emp_1.employee_id + 1 =emp_2.employee_id
;

-- multiple joins
select*
from employee_demographics as dem
inner join employee_salary as sal
on dem.employee_id = sal.employee_id
inner join parks_departments as pd
on sal.dept_id = pd.department_id
;

select* 
from parks_departments;

select dem.first_name , sal.salary
from employee_demographics as dem
cross join employee_salary as sal ;