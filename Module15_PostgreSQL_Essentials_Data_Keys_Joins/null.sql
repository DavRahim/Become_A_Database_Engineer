--null select
select *  from students where email is not null

--coalesce
select coalesce(null, null, 2, 3)
select first_name, age, coalesce(email, 'Nott Provied') as email from students


