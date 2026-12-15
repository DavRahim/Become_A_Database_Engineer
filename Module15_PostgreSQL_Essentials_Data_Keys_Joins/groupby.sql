SELECT
  country,
  avg(age)
FROM
  students
GROUP BY
  country
  --Count students by country
SELECT
  country,
  count(*)
FROM
  students
GROUP BY
  country
  -- Count student by grade
SELECT
  grade,
  count(*)
FROM
  students
GROUP BY
  grade
  --GROUP BY With HAVING;
  --Courses with more than 4 students
SELECT
  course,
  count(*)
FROM
  students
GROUP BY
  course
HAVING
  count(*) >= 4
  --Countries where average student age is greater than 21
SELECT
  country,
  avg(age)
FROM
  students
GROUP BY
  country
HAVING
  avg(age) > 21