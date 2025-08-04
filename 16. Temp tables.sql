-- Temporary Tables
create temporary table  temp_table
(first_name varchar(50),
last_name varchar(50),
fav_movie  varchar(50)
);
select * from temp_table;
insert into temp_table values('Nadeem', 'Jan', 'super man');
insert into temp_table values('Talha', 'Durrani', 'Fast and Furious');
insert into temp_table values('Shayan', 'Khan', 'Cartoon');
select * from temp_table;

-- To create a temporay table into employee_salary
 
create	temporary table salary_over_50k
select *
from employee_salary
where salary >= 50000;

select * from salary_over_50k;