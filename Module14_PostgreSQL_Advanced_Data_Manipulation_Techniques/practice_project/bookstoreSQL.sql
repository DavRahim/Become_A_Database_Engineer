CREATE TABLE customers (
  customer_id serial PRIMARY KEY,
  first_name varchar(50),
  last_name varchar(50),
  email varchar(100) NOT NULL,
  city varchar(50),
  country varchar(50),
  registration_date date
);


INSERT INTO
  customers (
    first_name,
    last_name,
    email,
    city,
    country,
    registration_date
  )
VALUES
  (
    'sophia',
    'Smith',
    'sophia.smith@email.com',
    'New York',
    'USA',
    '2023-01-15'
  ),
  (
    'Mia',
    'Thompson',
    'mia.t@email.com',
    'Paris',
    'France',
    '2023-04-08'
  ),
  (
    'Ethan',
    'White',
    'ethan.white@email.com',
    'Berlin',
    'Germany',
    '2023-02-11'
  ),
  (
    'Charlotte',
    'Harris',
    'charlotte.h@email.com',
    'Rome',
    'Italy',
    '2023-03-22'
  ),
  (
    'Benjamin',
    'Clark',
    'ben.clark@email.com',
    'Amsterdam',
    'Netherlands',
    '2023-01-19'
  ),
  (
    'Amelia',
    'Lewis',
    'amelia.l@email.com',
    'Tokyo',
    'Japan',
    '2023-04-01'
  ),
  (
    'Henry',
    'Walker',
    'henry.walker@email.com',
    'Seoul',
    'South Korea',
    '2023-03-09'
  ),
  (
    'Evelyn',
    'Hall',
    'evelyn.h@email.com',
    'Dhaka',
    'Bangladesh',
    '2023-02-25'
  ),
  (
    'Alexander',
    'Allen',
    'alex.allen@email.com',
    'Mumbai',
    'India',
    '2023-04-15'
  ),
  (
    'Harper',
    'Young',
    'harper.young@email.com',
    'Cairo',
    'Egypt',
    '2023-01-30'
  ),
  (
    'Daniel',
    'King',
    'daniel.king@email.com',
    'Dubai',
    'UAE',
    '2023-03-27'
  );


CREATE TABLE books (
  book_id serial PRIMARY KEY,
  title varchar(200),
  author varchar(100),
  genre varchar(50),
  price numeric(10, 2),
  publication_year int,
  stock_quantity int
);


INSERT INTO
  books (
    title,
    author,
    genre,
    price,
    publication_year,
    stock_quantity
  )
VALUES
  (
    'The Great Gatsby',
    'F. Scott Fitzgerald',
    'Fiction',
    12.99,
    1925,
    45
  ),
  (
    'To Kill a Mockingbird',
    'Harper Lee',
    'Fiction',
    14.99,
    1960,
    32
  ),
  (
    '1984',
    'George Orwell',
    'Science Fiction',
    13.99,
    1949,
    28
  ),
  (
    'Pride and Prejudice',
    'Jane Austen',
    'Romance',
    11.99,
    1813,
    50
  ),
  (
    'The Catcher in the Rye',
    'J.D. Salinger',
    'Fiction',
    12.99,
    1951,
    22
  ),
  (
    'Harry Potter and the Sorcerer Stone',
    'J.K. Rowling',
    'Fantasy',
    19.99,
    1997,
    60
  ),
  (
    'The Hobbit',
    'J.R.R. Tolkien',
    'Fantasy',
    15.99,
    1937,
    38
  ),
  (
    'Brave New World',
    'Aldous Huxley',
    'Science Fiction',
    13.99,
    1932,
    25
  ),
  (
    'The Lord of the Rings',
    'J.R.R. Tolkien',
    'Fantasy',
    29.99,
    1954,
    41
  ),
  (
    'Animal Farm',
    'George Orwell',
    'Fiction',
    10.99,
    1945,
    55
  ),
  (
    'Fahrenheit 451',
    'Ray Bradbury',
    'Science Fiction',
    12.99,
    1953,
    30
  ),
  (
    'The Great Adventure',
    'John Anderson',
    'Fiction',
    16.99,
    2020,
    18
  ),
  (
    'Mystery in Paris',
    'Marie Dubois',
    'Mystery',
    14.99,
    2019,
    27
  ),
  (
    'Romance in Rome',
    'Isabella Rossi',
    'Romance',
    13.99,
    2021,
    35
  );


CREATE TABLE orders (
  order_id serial PRIMARY KEY,
  customer_id int NOT NULL REFERENCES customers (customer_id),
  book_id int NOT NULL REFERENCES books (book_id),
  order_date date,
  quantity int,
  total_amount numeric(10, 2)
);


INSERT INTO
  orders (
    order_id,
    customer_id,
    book_id,
    order_date,
    quantity,
    total_amount
  )
VALUES
  (1, 1, 1, '2023-05-10', 2, 25.98),
  (2, 1, 6, '2023-05-15', 1, 19.99),
  (3, 2, 3, '2023-05-12', 1, 13.99),
  (4, 3, 2, '2023-05-11', 3, 44.97),
  (5, 4, 7, '2023-05-13', 1, 15.99),
  (6, 5, 9, '2023-05-14', 2, 59.98),
  (7, 2, 4, '2023-05-16', 1, 11.99),
  (8, 6, 6, '2023-05-17', 2, 39.98),
  (9, 7, 1, '2023-05-18', 1, 12.99),
  (10, 8, 8, '2023-05-19', 1, 13.99),
  (11, 1, 10, '2023-06-01', 2, 21.98),
  (12, 3, 5, '2023-06-02', 1, 12.99),
  (13, 9, 11, '2023-06-03', 3, 38.97),
  (14, 10, 12, '2023-06-04', 1, 16.99),
  (15, 4, 13, '2023-06-05', 2, 29.98),
  (16, 5, 14, '2023-06-06', 1, 13.99),
  (17, 2, 6, '2023-06-07', 1, 19.99),
  (18, 7, 3, '2023-06-08', 2, 27.98);


--1.Display all books with their titles and prices, ordered by price (lowest to highest)
SELECT
  title,
  price
FROM
  books
ORDER BY
  price ASC;


SELECT
  *
FROM
  customers;


--2.Find all distinct countries where customers are from
--or sotonto
SELECT DISTINCT
  country
FROM
  customers;


--3.Find all books whose titles start with "The"
SELECT
  *
FROM
  books
WHERE
  title ILIKE 'the%';


--not casesensecive
SELECT
  *
FROM
  books
WHERE
  title LIKE 'The%';


--casesencetive
--4.Change the column name first_name to customer_first_name in the customers table
SELECT
  first_name AS customer_first_name
FROM
  customers;


--5.Find all books in the Fantasy genre
SELECT
  *
FROM
  books
WHERE
  genre = 'Fantasy';


--6.Count the total number of orders in the database;
SELECT
  count(*)
FROM
  orders;


--7.Find the average price of books by genre, but only show genres with an average price greater than $14
SELECT
  genre,
  avg(price) AS average_price
FROM
  books
GROUP BY
  genre
HAVING
  avg(price) > 14
  --8.Find all customers whose email addresses end with .com and are from either USA or UK
SELECT
  *
FROM
  customers
WHERE
  email = '%.com'
  OR country = 'USA'
  OR country = 'UK';


--9.Display all customers with their full name in uppercase (concatenated first and last name),
--original email, and city in lowercase.
--Only show customers from USA or UK.
SELECT
  upper(concat(first_name, last_name)) AS full_name,
  lower(email),
  lower(email)
FROM
  customers
WHERE
  country = 'USA'
  OR country = 'Japan'
  --10.Find the total revenue, average order amount, maximum order amount, and
  --minimum order amount from all orders placed in June 2023.
SELECT
  sum(total_amount) AS total_revenue,
  avg(total_amount) AS average_order_amount,
  max(total_amount) AS maximum_order_amount,
  min(total_amount) AS minimum_order_amount
FROM
  orders
WHERE
  order_date >= '2023-06-01'
  AND order_date < '2023-07-01';










