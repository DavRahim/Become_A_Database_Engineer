
--sub query
create table employees (
  id serial primary key,
  name varchar(50),
  department varchar(50),
  salary int
)

--drop table employees

--insert emaplloyey
INSERT INTO employees (name, department, salary)
VALUES
('John Smith', 'HR', 45000),
('Emma Johnson', 'Finance', 60000),
('Michael Brown', 'IT', 75000),
('Sophia Davis', 'Marketing', 55000),
('James Wilson', 'Sales', 50000),
('Olivia Taylor', 'IT', 80000),
('William Anderson', 'Finance', 65000),
('Ava Martinez', 'HR', 48000),
('Lucas Garcia', 'Marketing', 58000),
('Isabella Rodriguez', 'Sales', 52000);

-- Find whic employee gets the highest salary;
select * from employees 
where salary = (select max(salary) from employees)

--find employees who earn more than the average salary;
select * from employees 
where salary > (select avg(salary) from employees)

--Name  of the employee who gets the highest salary in HR department;

select * from employees 
where salary = (
  select max (salary) from employees
  where department = 'HR'
)















