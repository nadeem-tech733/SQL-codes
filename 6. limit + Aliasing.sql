-- limit and Aliasing( limit mean how many rows)

select * from
parks_and_recreation.employee_demographics
order by age Desc
limit  4 ;

select * from
parks_and_recreation.employee_demographics
order by age Desc
limit  2, 1 ;  -- 2, 1 mean after 2nd row the immediate 1st row

-- Aliasing
select gender, avg(age) as AVG
 from
parks_and_recreation.employee_demographics
group by gender;

select gender, avg(age) as AVG
 from
parks_and_recreation.employee_demographics
group by gender
having avg(age) > 40;