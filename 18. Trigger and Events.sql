-- TRIGGER
-- To insert new values to the existance table we use triggers
DELIMITER $$
create trigger employee_insert
         AFTER INSERT ON employee_salary
         FOR EACH ROW	
BEGIN
	INSERT INTO employee_demographics (employee_id, first_name, last_name)
    VALUES(new.employee_id, new.first_name, new.last_name);
END $$
DELIMITER ;

INSERT INTO employee_salary (employee_id, first_name, last_name, occupation, dept_id)
    VALUES('13', 'Heery', 'cliff', 'Manager', 5);
 INSERT INTO employee_salary (employee_id, first_name, last_name, occupation, salary, dept_id)
    VALUES('14', 'John', 'Nash', 'Scienctist', '900000', '7');
 
 -- EVENTS
 DROP EVENT IF EXISTS delete_retirees;
DELIMITER $$
CREATE EVENT delete_retirees
ON SCHEDULE EVERY 30 SECOND
DO BEGIN
	DELETE
	FROM parks_and_recreation.employee_demographics
    WHERE age >= 60;
END $$
 
  
  select * 
    from employee_demographics;