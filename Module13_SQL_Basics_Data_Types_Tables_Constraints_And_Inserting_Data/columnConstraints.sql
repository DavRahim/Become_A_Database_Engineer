-- Primary Key (unique identifier)
-- NOT NULL (Must have a value)
-- UNIQUE (no duplicate values allowed)
-- CHECK (condition must be true)
-- DEFAULT (auto value if not given)
-- FOREIGN KEY (must exist in another table)

create table students(
  id serial primary key,
  username varchar(20) not null,
  email varchar(100) unique,
  age smallint check (age >= 30),
  isActive boolean default true
)

drop table students;


create table students(
  id serial,
  username varchar(20) not null ,
  email varchar(100) unique,
  age smallint check (age >= 30),
  isActive boolean default true,
  primary key(username, email),
  unique(username)
)