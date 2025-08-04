# where clause
select * from 
parks_and_recreation.employee_salary
where  salary >=  60000;

select * from 
parks_and_recreation.employee_salary
where  salary <  50000;

select * from 
parks_and_recreation.employee_demographics
where  gender = 'Male';

select * from 
parks_and_recreation.employee_demographics
where  birth_date < '1985-02-01';

select * from 
parks_and_recreation.employee_demographics
where  birth_date < '1985-02-01'
or gender = 'Male';

select * from 
parks_and_recreation.employee_demographics
where  birth_date < '1985-02-01'
 or not gender = 'Male';
 
 select * from 
parks_and_recreation.employee_demographics
where  (first_name = 'Leslie' 
 and gender = 'Female');

# LIke Statment, % mean anythig
 select * from 
parks_and_recreation.employee_demographics
where  first_name LIKE  'Jer%';
 
 select * from 
parks_and_recreation.employee_demographics
where  first_name LIKE  '%er%';
 
  select * from 
parks_and_recreation.employee_demographics
where  first_name LIKE  'a%';

# _ mean one character, __ two characters

select * from 
parks_and_recreation.employee_demographics
where  first_name LIKE  'a___';

select * from 
parks_and_recreation.employee_demographics
where  birth_date LIKE  '1989__%'