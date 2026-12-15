-- Scalar function
-- upper, lower, concat, length

--Upper
SELECT
  upper(first_name) AS first_name_in_upper,
  first_name,
  age,
  country
FROM
  students

--lower
SELECT
  lower(first_name) AS first_name_in_lower,
  first_name,
  age,
  country
FROM
  students
  
 --concat 
SELECT
  concat(first_name, last_name) AS full_name_in_lower,
  first_name,
  age,
  country
FROM
  students

  --length
SELECT
  length(first_name, last_name) AS full_name_in_lower,
  first_name,
  age,
  country
FROM
  students

--Aggregate function
-- avg, max, min, sun, count

select avg(age) from students
select max(age) as max_age from students
select min(age) as min_age from students
select sum(age) as sum_age from students
select count(*) from students;















