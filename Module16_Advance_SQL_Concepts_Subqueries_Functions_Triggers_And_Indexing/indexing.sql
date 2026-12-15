
--Indexing
explain analyse
select * from person where email = 'abdur@gmail.com'

create index inx_users_email
on person(email)


