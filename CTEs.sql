-- CTEs--
select gender, 
avg(age) ,max(age),min(age),count(age)
from employee_demographics as dem 
join employee_salary as sal
	on dem.employee_id = sal.employee_id
group by gender;

with cte_example (GENDER,AVG_SAL,MAX_SAL,MIN_SAL,COUNT_SAL ) as
(
select gender, 
avg (salary)as avg_sal ,max(salary) as max_sal ,
min(salary) as min_sal ,count(salary) as count_sal 
from employee_demographics as dem 
join employee_salary as sal
	on dem.employee_id = sal.employee_id
group by gender
)
select *
from cte_example
;

-- combine two tables

with cte_exp1 as
(
Select employee_id,age, gender,birth_date
from employee_demographics
where birth_date > '1899-01-01'
),
 cte_exp2 as 
(
select employee_id,salary
from employee_salary
where salary > '50000'
)
select *
from cte_exp1
join cte_exp2
	on cte_exp1.employee_id = cte_exp2.employee_id
;    