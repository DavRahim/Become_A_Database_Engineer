-- DATABASE CREATION & DELETION
-- Create a new database
--create database school;

--Delete (drop) a database completely
drop database students;

-- TABLE CREATION
--create a new table

CREATE TABLE students(
  id serial,
  name varchar(50),
  age int,
  isActive boolean,
  dob date
);

-- TABLE DELETETION & CLEARING
-- delete (drop) the table permanently
drop table students;


-- Drop + recreate if already exist (safe way)
drop table if exists students;


