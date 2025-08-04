-- windows functions

select gender, avg(salary) 
from employee_demographics as dem
Join employee_salary as sal
ON dem.employee_id = sal.employee_id
group by gender;

-- Example: To find the average salary of individual

select dem.first_name, dem.last_name, avg(salary) 
from employee_demographics as dem
Join employee_salary as sal
ON dem.employee_id = sal.employee_id
group by dem.first_name, dem.last_name, gender;

-- Example: To find the cummulative salary of the Male seperately and Female seperately. 

select dem.first_name, dem.last_name, gender, salary,
sum(salary) over (partition by gender order by dem.employee_id) as Rolling_total
from employee_demographics as dem
Join employee_salary as sal
ON dem.employee_id = sal.employee_id
;

-- To insert row number column
select dem.employee_id, dem.first_name, dem.last_name, gender, salary,
Row_number() over ()
from employee_demographics as dem
Join employee_salary as sal
ON dem.employee_id = sal.employee_id
;
-- Ex: To find row number of individual Male and Female i.e by gender
select dem.employee_id, dem.first_name, dem.last_name, gender, salary,
Row_number() over ( partition by gender)
from employee_demographics as dem
Join employee_salary as sal
ON dem.employee_id = sal.employee_id;

select dem.employee_id, dem.first_name, dem.last_name, gender, salary,
Row_number() over ( partition by gender order by salary Desc) as Salary_order
from employee_demographics as dem
Join employee_salary as sal
ON dem.employee_id = sal.employee_id;

-- To find the Rank 

select dem.employee_id, dem.first_name, dem.last_name, gender, salary,
Row_number() over ( partition by gender order by salary Desc) as Salary_order,
rank() over ( partition by gender order by salary Desc) as rank_num
from employee_demographics as dem
Join employee_salary as sal
ON dem.employee_id = sal.employee_id;

-- To find the dense Rank

select dem.employee_id, dem.first_name, dem.last_name, gender, salary,
Row_number() over ( partition by gender order by salary Desc) as Salary_order,
rank() over ( partition by gender order by salary Desc) as rank_num,
dense_rank() over ( partition by gender order by salary Desc) as dense__rank 
from employee_demographics as dem
Join employee_salary as sal
ON dem.employee_id = sal.employee_id;