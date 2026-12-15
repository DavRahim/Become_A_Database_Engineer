--function
CREATE FUNCTION emp_count () returns int language sql AS $$
  select count(*) from employees
$$
SELECT
  emp_count ()
  --Function -2
CREATE FUNCTION delete_emp_id (emp_id int) returns void language sql AS $$
  delete from employees where id = emp_id
$$
SELECT
  delete_emp_id (5)
  --Procedure
CREATE EXTENSION IF NOT EXISTS plpgsql;


CREATE PROCEDURE delete_cmp_byid (p_emp_id int) LANGUAGE plpgsql AS $$
BEGIN
    DELETE FROM employees
    WHERE id = p_emp_id;
END;
$$;


CALL delete_cmp_byid (4);


CREATE PROCEDURE increase_low_salary (department_name varchar(50)) LANGUAGE plpgsql AS $$
  declare
  avg_salary int;
  begin

  select avg(salary) into avg_salary from employees
  where department = department_name;

  update employees set salary = salary * 1.1
  where department = department_name and salary < avg_salary;
  end;
  $$

--single chaeck
  
SELECT
  avg(salary)
FROM
  employees
WHERE
  department = 'HR'

CALL increase_low_salary ('HR');
