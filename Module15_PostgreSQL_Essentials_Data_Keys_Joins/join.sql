
create table employees(
  emp_id INT,
  emp_name varchar(50),
  dept_id INT
)

create table departmants(
  dept_id INT,
  dept_name varchar(50)
)


--Inserting sample data
insert into employees values (1,'john Doe', 101)
insert into employees values (2,'john smait', 102)

  
insert into departmants values (101,'Human Resuces')
insert into departmants values (102,'Marketing')

  
-- cross join
select * from employees
cross join departmants

  --natural join
select * from employees
natural join departmants

