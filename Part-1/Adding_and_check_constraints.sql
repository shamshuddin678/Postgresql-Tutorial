--  set the uuid to id and remove the id 
alter table users drop constraint users_pkey;
alter table users drop id;
alter table users rename column new_id to id;
alter table users add primary key (id);

select * from users;

-- constraints
-- 1.NOT NULL constraint

alter table users alter column display_name set not null;  -- The display_name column cannot contains the NULL values
alter table users alter column email set not null;  -- The email column cannot contains the NULL values

-- 2.UNIQUE constraint
alter table users add constraint users_email_key unique (email); -- Every non-NULL email value must be unique.

-- 3.CHECK constraint
-- When you add the CHECK constraint, PostgreSQL checks all existing records. to statify the constraint
alter table users add constraint users_age_check check (age >= 18);

