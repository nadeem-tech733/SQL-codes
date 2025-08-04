-- CASE STATEMENT
SELECT first_name, last_name, age,
CASE
when age < 40 Then 'YOUNG'
END as young
FROM employee_demographics;

SELECT first_name, last_name, age,
CASE
when age < 30 Then 'Young'
when age between 31 and 50 then 'old'
when age >= 50 then 'Near to retirement'
END as age_bracket
FROM employee_demographics;

select *
from employee_salary;


select first_name, last_name, salary,
CASE
WHEN salary < 50000 then  salary  * 1.05
when salary > 50000 then  salary  * 1.07
END as New_salary ,
case
when dept_id = 6 then salary * .10
end as Bonus_salary
from employee_salary;