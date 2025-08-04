-- Joins
select * from employee_demographics;

select * from employee_salary;

select * from parks_departments;


-- Inner Joins( A intersection B)

select * from 
employee_demographics AS dem
Inner join employee_salary AS sal
ON
dem.employee_id = sal.employee_id
;

select dem.employee_id, age, occupation
 from employee_demographics as dem
Inner join employee_salary as sal
on
dem.employee_id = sal.employee_id
;

-- OUTER JOINS(left or right)
select *
from employee_demographics as dem
left join employee_salary as sal
ON
dem.employee_id = sal.employee_id
;


select * 
from employee_demographics as dem
right join employee_salary as sal
ON
dem.employee_id = sal.employee_id
;

-- SELF JOIN

select * 
from employee_salary as emp1
Join employee_salary as emp2
ON emp1.employee_id = emp2.employee_id
  ;
  

select * 
from employee_salary as emp1
Join employee_salary as emp2
ON emp1.employee_id  = emp2.employee_id
  ;
 



-- Joining multiples together

select *
from employee_demographics as dem
inner join employee_salary as sal
on dem.employee_id = sal.employee_id
INNER JOIN	parks_departments AS PD
on sal.dept_id = pd.department_id;


select * 
from parks_departments;