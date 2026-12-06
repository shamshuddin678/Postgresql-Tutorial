--  to see the all the databases
select datname
from pg_database;
-- create a table
create table users(
    id serial primary key,
    display_name text
) --  check table structure
select column_name,
    data_type,
    is_nullable,
    column_default
from information_schema.columns
where table_name = 'users';
-- insert values
--  here inserting into the users table which is (display_name) and the values are values ('val1'),('val2')...
insert into users (display_name)
values ('rohit'),
('raju');
insert into users (display_name)
values ('harry'),
('proxy');
-- fetch the users table
select *
from users
where display_name like 'p%'
order by id desc;
select *
from users
order by id desc;
-- id descending order
select *
from users
order by display_name desc;
-- display_name descending order
-- update
update users
set display_name = 'proxy coders'
where id = 4;
update users
set display_name = 'harry bhai'
where id = 3;
select *
from users;
-- delete
delete from users
where id = 1;
select *
from users;
/* uuid(universally unique identifer :- With UUIDs, IDs are much harder to guess:
example of id : /users/550e8400-e29b-41d4-a716-446655440000/) -> to alter add columns purpose . 
for uuid we need to create extension from pgcrypto 
pgcrypto provides cryptographic functions, including functions for generating random values.
 */
create extension if not exists pgcrypto;
--  altering the table users 
alter table users
add column new_id uuid default gen_random_uuid();
alter table users
add column email text;
alter table users
add column age int;
alter table users
add column created_at timestamptz not null default now();
select *
from users;
-- update the add columns
update users
set email = 'raju@gmail.com'
where id = 2;
update users
set email = 'harry98@gmail.com'
where id = 3;
update users
set email = 'proxy21@gmail.com'
where id = 4;
update users
set age = 19
where id = 2;
update users
set age = 24
where id = 3;
update users
set age = 20
where id = 4;
select *
from users;