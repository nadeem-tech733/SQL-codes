-- Unions
 select * 
 from employee_demographics
 union	
 select * 
 from employee_salary
 ;
 
 select first_name, last_name 
 from employee_demographics
 union	
 select first_name, last_name
 from employee_salary
 ;
 
 -- Union all
 select first_name, last_name, 
 from employee_demographics
 union all	
 select first_name, last_name
 from employee_salary
 ;
 
 select first_name, last_name 
 from employee_demographics
 where age > 50
 union 
 select first_name, last_name
 from employee_salary
 where salary > 70000
 ;
 
 
 select first_name, last_name, 'OLD' as label 
 from employee_demographics
 where age > 45
 union 
 select first_name, last_name, ' senior employee' as label
 from employee_salary
 where salary > 70000
 ;
 
 
 select first_name, last_name, 'OLD Man' as label 
 from employee_demographics
 where age > 50 And gender = 'Male'
 union 
 select first_name, last_name, ' old lady' as label
 from employee_demographics
 where age > 40 and gender = 'Female'
 UNION
 select first_name, last_name, ' Highly paid Employee' as label
 from employee_salary
 where salary > 70000
 order by first_name, last_name
 ;