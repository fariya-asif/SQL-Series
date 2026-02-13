-- triggers and events
select *
from employee_demoghraphics;

select *
from employee_salary;

delimiter $$
Create trigger employee_insert
	after insert on employee_salary
    for each row
begin
	insert into employee_demographics (employee_id,first_name,last_name)
    values( new.employee_id,new.first_name,new.last_name)
    ;
end $$
delimiter ;  
  
INSERT INTO employee_salary ( employee_id,first_name,last_name, occupation,salary,dept_id)
values(13,'fariya','asif','finance',400000,null)

 -- Events--
delimiter $$
create event delete_retirees
on schedule every 30 second
do 
begin 
	delete
	from employee_salary
    where age >= 60;
end $$
delimiter ;
show variables like 'events%'