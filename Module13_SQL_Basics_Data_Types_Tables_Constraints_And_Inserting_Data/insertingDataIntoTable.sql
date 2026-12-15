--create a table 
CREATE TABLE person (
  id serial PRIMARY KEY,
  username varchar(50) UNIQUE,
  email varchar(50) UNIQUE,
  age int CHECK (age >= 20),
  isActive boolean DEFAULT TRUE
)
--single-row insert
INSERT INTO
  person (id, username, email, age, isActive)
VALUES
  (1, 'abdur', 'abdur@gmail.com', 28, TRUE);


INSERT INTO
  person (id, username, email, age)
VALUES
  (2, 'jamal', 'jamal@gmail.com', 20);


SELECT
  *
FROM
  person;


-- Multi-row insert
INSERT INTO
  person (username, email, age)
VALUES
  ('samal', 'samal@gmail.com', 20),
  ('baddal', 'baddal@gmail.com', 30),
  ('jabbar', 'jabbar@gmail.com', 24);


-- Without column insert
INSERT INTO
  person
VALUES
  (4, 'jamal1', 'jamal1@gmail.com', 23, TRUE);