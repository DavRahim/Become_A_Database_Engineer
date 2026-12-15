CREATE TABLE employees (
  employee_id serial PRIMARY KEY,
  employee_name varchar(50),
  department_id int REFERENCES departments (department_id),
  salary decimal(10, 2),
  hire_date DATE
)
  --Insert Data
INSERT INTO
  employees (employee_name, department_id, salary, hire_date)
VALUES
  ('John Smith', 1, 55000.00, '2022-01-15'),
  ('Emma Johnson', 2, 62000.00, '2021-03-10'),
  ('Michael Brown', 3, 48000.00, '2023-05-20'),
  ('Sophia Davis', 4, 53000.00, '2020-11-08'),
  ('James Wilson', 5, 75000.00, '2019-07-12'),
  ('Olivia Taylor', 6, 68000.00, '2021-09-25'),
  ('William Anderson', 7, 45000.00, '2023-02-14'),
  ('Ava Martinez', 8, 59000.00, '2022-06-30'),
  ('Lucas Garcia', 9, 72000.00, '2020-04-18'),
  ('Isabella Rodriguez', 10, 51000.00, '2022-12-05');


--creating the department table
CREATE TABLE departments (
  department_id serial PRIMARY KEY,
  department_name varchar(50)
)

  -- Insert data
INSERT INTO
  departments (department_name)
VALUES
  ('Human Resources'),
  ('Finance'),
  ('Marketing'),
  ('Sales'),
  ('Information Technology'),
  ('Research and Development'),
  ('Customer Service'),
  ('Operations'),
  ('Legal'),
  ('Administration');


--1. Inner join to retrive employee and deperment infromation;
SELECT
  *
FROM
  employees as e
  INNER JOIN departments as d ON e.department_id = d.department_id

--using
SELECT
  *
FROM
  employees
  INNER JOIN departments using(department_id)


--2. Show Department name With Average Salary;
select department_name, avg(salary) from employees inner join departments using(department_id)
 group by department_name

--3. Count Employees in each Department;
select department_name, count(*) from employees inner join departments using(department_id)
 group by department_name

--4. Find the Depertments name with the Hight average Salary;
select department_name, round(avg(salary)) as avg_salary from employees
join departments using(department_id)
group by department_name order by avg_salary desc limit 1

--5. Count Employess Hired Each Year;

select extract(year from hire_date) as hired_year, count(*) from employees 
group by hired_year
