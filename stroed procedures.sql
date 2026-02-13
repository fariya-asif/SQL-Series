-- stired procedures --
delimiter $$
create procedure large_salaries2()
begin
	select *
	from employee_salary
	where salary >= 50000;
	select *
	from employee_salary
	where salary >= 10000;
    
    
end $$
delimiter ;
call large_salaries2();

-- parameters
delimiter $$
create procedure return_salary( salary_return int) 
begin
	select *
	from employee_salary
	where employee_id = salary_return ;
End $$
delimiter ;
call return_salary(1)




;