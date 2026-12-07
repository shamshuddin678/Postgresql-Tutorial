/*
->CTE is not exclusive to 
PostgreSQL. MySQL also supports 
CTEs. In fact, many modern 
relational databases support them.

->The syntax is almost identical to mysql
*/

/* 
WITH → Starts the CTE.
cte_name → Name of your temporary result.
AS → Defines what the CTE contains.
Inner SELECT → Produces the result.
Outer SELECT → Uses that result.
*/

-- without cte
select * from users where age >= 20;

-- with cte
with adult_users as (
    select *
    from users
    where age >= 20
)
select * from adult_users;


-- multiple cte's

with adult_users as (
    select *
    from users
    where age >= 20
),
user_emails as (
    select display_name, email
    from adult_users
)
select * from user_emails;