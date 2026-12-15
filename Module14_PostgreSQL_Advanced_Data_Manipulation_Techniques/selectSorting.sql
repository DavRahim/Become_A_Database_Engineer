--Creaete table
CREATE TABLE students (
  student_id serial PRIMARY KEY,
  first_name varchar(50) NOT NULL,
  last_name varchar(50) NOT NULL,
  age int,
  grade char(2),
  course varchar(50),
  email varchar(100) UNIQUE,
  dob date,
  blood_group varchar(5),
  country varchar(50)
)
--Insert Data
INSERT INTO
  students (
    first_name,
    last_name,
    age,
    grade,
    course,
    email,
    dob,
    blood_group,
    country
  )
VALUES
  (
    'John',
    'Smith',
    20,
    'A+',
    'Computer Science',
    'john.smith1@example.com',
    '2004-03-15',
    'O+',
    'USA'
  ),
  (
    'Emma',
    'Johnson',
    21,
    'A',
    'Mathematics',
    'emma.johnson@example.com',
    '2003-07-22',
    'A+',
    'Canada'
  ),
  (
    'Liam',
    'Williams',
    19,
    'B+',
    'Physics',
    'liam.williams@example.com',
    '2005-01-10',
    'B+',
    'UK'
  ),
  (
    'Olivia',
    'Brown',
    22,
    'A-',
    'Chemistry',
    'olivia.brown@example.com',
    '2002-11-05',
    'AB+',
    'Australia'
  ),
  (
    'Noah',
    'Jones',
    20,
    'B',
    'Biology',
    'noah.jones@example.com',
    '2004-05-18',
    'O-',
    'USA'
  ),
  (
    'Sophia',
    'Garcia',
    23,
    'A+',
    'Software Engineering',
    'sophia.garcia@example.com',
    '2001-08-12',
    'A-',
    'Spain'
  ),
  (
    'James',
    'Miller',
    18,
    'C+',
    'History',
    'james.miller@example.com',
    '2006-04-30',
    'B-',
    'Germany'
  ),
  (
    'Isabella',
    'Davis',
    21,
    'A',
    'Economics',
    'isabella.davis@example.com',
    '2003-09-14',
    'O+',
    'Italy'
  ),
  (
    'Benjamin',
    'Rodriguez',
    22,
    'B+',
    'Finance',
    'benjamin.rodriguez@example.com',
    '2002-02-20',
    'AB-',
    'Mexico'
  ),
  (
    'Mia',
    'Martinez',
    19,
    'A-',
    'English',
    'mia.martinez@example.com',
    '2005-06-08',
    'A+',
    'Argentina'
  ),
  (
    'William',
    'Hernandez',
    20,
    'B',
    'Political Science',
    'william.hernandez@example.com',
    '2004-12-17',
    'O+',
    'Brazil'
  ),
  (
    'Charlotte',
    'Lopez',
    21,
    'A+',
    'Data Science',
    'charlotte.lopez@example.com',
    '2003-03-28',
    'B+',
    'France'
  ),
  (
    'Lucas',
    'Gonzalez',
    22,
    'B-',
    'Statistics',
    'lucas.gonzalez@example.com',
    '2002-07-11',
    'A-',
    'Chile'
  ),
  (
    'Amelia',
    'Wilson',
    20,
    'A',
    'Computer Engineering',
    'amelia.wilson@example.com',
    '2004-10-03',
    'O-',
    'New Zealand'
  ),
  (
    'Henry',
    'Anderson',
    23,
    'C+',
    'Computer Engineering',
    'henry.anderson@example.com',
    '2001-05-26',
    'AB+',
    'Sweden'
  ),
  (
    'Evelyn',
    'Thomas',
    19,
    'B+',
    'Computer Engineering',
    'evelyn.thomas@example.com',
    '2005-08-19',
    'B+',
    'Norway'
  ),
  (
    'Alexander',
    'Taylor',
    21,
    'A-',
    'Cyber Security',
    'alexander.taylor@example.com',
    '2003-01-07',
    'O+',
    'India'
  ),
  (
    'Harper',
    'Moore',
    22,
    'B+',
    'Artificial Intelligence',
    'harper.moore@example.com',
    '2002-09-25',
    'A+',
    'Japan'
  ),
  (
    'Daniel',
    'Jackson',
    20,
    'A',
    'Mechanical Engineering',
    'daniel.jackson@example.com',
    '2004-06-13',
    'B-',
    'South Korea'
  ),
  (
    'Abigail',
    'Martin',
    18,
    'A+',
    'Business Administration',
    'abigail.martin@example.com',
    '2006-02-01',
    'O+',
    'Bangladesh'
  );


--Using SELECT
SELECT
  *
FROM
  students
SELECT
  first_name,
  age
FROM
  students
  --Coulumn Alias
SELECT
  first_name AS "Firt Name",
  age AS user_age
FROM
  students;


--Sorting
SELECT
  first_name,
  blood_group,
  country,
  age
FROM
  students
ORDER BY
  age ASC;


--Distinct
SELECT DISTINCT
  country
FROM
  students
  -- Filtering
  -- =Operator
  -- Select students from the Thiland;
SELECT
  first_name,
  age,
  course,
  country
FROM
  students
WHERE
  country = 'USA'
  --Select students with 'A' grade in physics;
SELECT
  first_name,
  age,
  course,
  grade
FROM
  students
WHERE
  grade = 'A+'
  --Select students with a specific blood group('A+');
SELECT
  *
FROM
  students
WHERE
  blood_group = 'A+'
  --OR Operator 
  -- Select students from the Nepal  or from bangladesh;
SELECT
  *
FROM
  students
WHERE
  country = 'USA'
  OR country = 'Bangladesh'

  
  --Select students with a grade of 'A' or 'B' in Mathematics or Physics
SELECT
  *
FROM
  students
WHERE
  (
    grade = 'A'
    OR grade = 'B'
  )
  AND (
    course = 'Computer Engineering'
    OR course = 'Chemistry'
  )

--AND Operator;
--Select students from the nepal the age is 20;

select * from students
where country = 'USA' and age = 20

--Select students from the nepal or from bangladesh and the age is 20

SELECT
  *
FROM
  students
WHERE
  (
    country = 'USA'
    OR country = 'Bangladesh'
  )
  AND (
    age = 20
  )

--Comparison Operators;
--select students older then 20
select * from students
where age < 20

select * from students
where country != 'USA'

select * from students
where country <> 'UK'

--select students whose age is between 30 and 22
select * from students
where age between 20 and 22

-- select distinct from age
select distinct age from students

--select students from bangladesh, india, or nepal.
select * from students
where country = 'Bangladesh' or country ='USA' or country = 'UK'

select * from students
where country in ('Bangladesh', 'USA', 'UK')

-- select students enrolled in 'Physics', 'Mathematics', or 'Biology'
select * from students
where course in ('Computer Science', 'Data Science')


--LIKE Vs ILIKE
--Select students whose first name start with 'A'.
select * from students
where first_name like 'A%'

select * from students
where first_name like '%a_'

select * from students
where email ilike 'A%'


-- Select students whose last name ends with 'n'
select * from students
where last_name ilike '%n'


--NOT oparator
--Scalar Function
--select student who are not from bangladesh
-- select students whose grade is not 'A'
select * from students
where not country = 'Bangladesh'

select * from students 
where not grade = 'A+'


--null 
INSERT INTO
  students (
    first_name,
    last_name,
    age,
    grade,
    course,
    dob,
    blood_group,
    country
  )
VALUES
  (
    'Johnnull',
    'Smith',
    20,
    'A+',
    'Computer Science',
    '2004-03-15',
    'O+',
    'USA'
  )





