
--Update
select * from students

update students set email = 'default@gmail.com' where email is null

update students set first_name = 'Ariful' where student_id = 1

-- Multiple Row Update
update students set grade = 'C' where student_id = 1 or student_id = 2
