
-- User Table
create table users (
  id serial primary key,
  username varchar(25) not null
)

insert into users(username) values ('akash'), ('batash'), ('sagor'), ('nodi')


-- Post table
create table posts(
  id serial primary key,
  title text not null,
  user_id int references users(id)
)


insert into posts(title, user_id) values
('Enjoy a sunny day with akash', 1),
('Enjoy a sunny day with batah', 2),
('Enjoy a sunny day with Nodi', 4),
('sagor a sunny day with sagor', 3)

--join, Inner Join

select p.id, title, username from posts as p
inner join users as u on p.user_id = u.id

  
select * from posts as p
left join users as u on p.user_id = u.id
  
select * from posts as p
right join users as u on p.user_id = u.id

  
select * from posts as p
right outer join users as u on p.user_id = u.id