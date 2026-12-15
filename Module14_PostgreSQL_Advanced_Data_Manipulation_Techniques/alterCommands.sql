-- create table
CREATE TABLE employee (id serial, name varchar(100), age int)

-- Remending table name
ALTER TABLE employee
RENAME TO employee

-- Add to column
ALTER TABLE employee
ADD COLUMN email varchar(50);

--Drop a column
ALTER TABLE employee
DROP COLUMN email;

-- Rename a column
ALTER TABLE employee
RENAME COLUMN name TO user_name;

--Modifying constraint;
ALTER TABLE employee
ALTER COLUMN user_name type varchar(50)
--Add constraint
ALTER TABLE employee
ALTER COLUMN email
SET NOT NULL;

--set default value;
INSERT INTO
    employee (user_name, age, email)
VALUES
    ('salam', 30, 'jamal@gamil.com')
ALTER employee after COLUMN email
SET DEFAULT 'test@gmail.com';

--Remove default;
ALTER TABLE employee
ALTER COLUMN
DROP DEFAULT

-- Add constraint (Table level constraint);
ALTER TABLE employee
ADD CONSTRAINT unique_employee_email UNIQUE (email)
  
ALTER TABLE employee
ADD CONSTRAINT pk_employee_email primary key (id)

-- Drop constraint;
alter table employee
  drop constratint unqiue_employye_email