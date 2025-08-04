-- CTEs common table Expressions

select gender, avg(salary), Max(salary), Min(salary), count(salary)
from employee_demographics as dem
Join	employee_salary as sal
on dem.employee_id = sal.dept_id
group by gender; 

-- example 1 by CTES

WITH CTE_EXAMPLE as
(select gender, avg(salary) as avg_sal,
 Max(salary) as max_sal,
 Min(salary) as min_sal,
 count(salary) as count_sal
from employee_demographics as dem
Join	employee_salary as sal
on dem.employee_id = sal.dept_id
group by gender
)
select * from CTE_EXAMPLE;