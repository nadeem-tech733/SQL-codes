-- unions
select first_name, last_name
from employee_demographics
union
select first_name, last_name
from employee_salary;

select first_name, last_name
from employee_demographics
union all
select first_name, last_name
from employee_salary;

select first_name, last_name, 'Old' as label
from employee_demographics
where age > 45;

-- union of multiple tables

select first_name, last_name, 'OLd Man' as label
from employee_demographics
where age > 40 and gender = 'Male'
union
select first_name, last_name, 'OLd lady' as label
from employee_demographics
where age > 40 and gender = 'Female'
Union
select first_name, last_name, 'Highly paid employee' as label
from employee_salary
where salary > 70000;
