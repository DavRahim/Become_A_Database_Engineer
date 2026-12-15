
--Trigger
CREATE FUNCTION delete_emp_id (emp_id int) returns void language sql AS $$
  delete from employees where id = emp_id
$$

create table employees_logs (
  id serial primary key,
  emp_name_id varchar(100),
  action varchar(25),
  action_time timestamp default now()
)

create trigger save_employee_delete_logs
after delete
on employees
for each row
execute function log_employee_deletion()


CREATE FUNCTION log_employee_deletion()
returns trigger
language plpgsql
as
$$
begin
  insert into employees_logs(emp_name, action) values (old.name, 'delete');
  return old;
end;
$$

select delete_emp_id(5)
