-- string functions
select length('skyfall');

select first_name, length(first_name)
from employee_demographics;

-- upper
select upper('sky')
;

select first_name, upper(first_name)
from employee_demographics;


-- lower
select lower('HELLO') ;
select first_name, lower(first_name)
from employee_demographics;


-- CONCAT ( to combine names)

SELECT first_name, last_name,
concat (first_name, ' ', last_name) as full_name
from employee_demographics
;

-- TRIM
select ('    Alex the Analyst   ') as Tutor;
select TRIM('    Alex the Analyst   ');

-- left Trim
select LTRIM('    Alex the Analyst   ');

-- Right Trim
select RTRIM('    Alex the Analyst   ');

-- Left
select first_name, left(first_name, 4)
from employee_demographics;

-- right string
select first_name, right(first_name, 2)
from employee_demographics;


select first_name, last_name, 
left(first_name, 4) as 'first four characters',
 right(first_name, 2) as ' two characters from right',
 substring(first_name, 3, 1),
 birth_date, substring(birth_date, 6, 2) as birth_month# display values after 6 places
from employee_demographics;

-- Replace
select first_name, REPLACE(first_name, 'A', 'z')
from employee_demographics;

-- Locate
select Locate('d', 'Nadeem Jan'); # To find the location of characters

select first_name, Locate('Ap',first_name)
from employee_demographics; 

select first_name, last_name, 
concat(first_name, ' ', last_name) as full_name
from employee_demographics; 

