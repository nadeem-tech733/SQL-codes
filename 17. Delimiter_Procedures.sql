-- stored procedure

USE `parks_and_recreation`;
DROP procedure IF EXISTS `large_salaries`;
DELIMITER $$
USE `parks_and_recreation`$$
create procedure large_salaries()
select * 
from employee_salary
where salary >= 50000;

-- To call this 

call parks_and_recreation.large_salaries();


-- Delimiter

DELIMITER $$
CREATE PROCEDURE large_salaries2()
BEGIN
      select *
	  from employee_salary
      where salary >= 50000;
	  select * 
	  from employee_salary
      where salary > 10000;
END $$
DELIMITER ;
 CALL large_salaries2();
 
 