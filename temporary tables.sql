-- Temporary tables ---
CREATE TEMPORARY TABLE  TEM_TABLE
( first_name varchar(50),
last_name varchar(50),
favourite_movie varchar (100)
);
select *
from TEM_TABLE ;

insert into TEM_TABLE
values('fariya','asif','enola homes');

select *
from TEM_TABLE;




create temporary table sal_over_50k
select*
from employee_salary
where salary >=50000
;
select * 
from  sal_over_50k
;