
-- 1. GROUP BY one column
-- Count how many users belong to each age group.
SELECT age, COUNT(*) AS users_count
FROM users
GROUP BY age
ORDER BY age;


-- 2. GROUP BY with more than one column
-- Make a group for each age + signup date combination.
SELECT
    age,
    created_at::DATE AS signup_date,
    COUNT(*) AS users_count
FROM users
GROUP BY age, created_at::DATE
ORDER BY age, signup_date;


-- 3. GROUP BY with WHERE
-- WHERE filters individual users BEFORE the groups are formed.
-- Only users aged 20 or above are grouped.
SELECT age, COUNT(*) AS users_count
FROM users
WHERE age >= 20
GROUP BY age
ORDER BY age;


-- 4. GROUP BY with HAVING
-- HAVING filters groups AFTER GROUP BY.
-- Show only age groups that contain more than one user.
SELECT age, COUNT(*) AS users_count
FROM users
GROUP BY age
HAVING COUNT(*) > 1
ORDER BY age;


-- 5. GROUP BY with WHERE and HAVING together
-- First keep users aged 18 or above.
-- Then keep only groups containing at least two users.
SELECT age, COUNT(*) AS users_count
FROM users
WHERE age >= 18
GROUP BY age
HAVING COUNT(*) >= 2
ORDER BY age;


-- 6. GROUP BY with ORDER BY
-- Sort age groups by the number of users, highest count first.
SELECT age, COUNT(*) AS users_count
FROM users
GROUP BY age
ORDER BY users_count DESC;


-- 7. GROUP BY an expression
-- Group users by the domain part of their email address.
SELECT
    split_part(email, '@', 2) AS email_domain,
    COUNT(*) AS users_count
FROM users
WHERE email IS NOT NULL
GROUP BY split_part(email, '@', 2)
ORDER BY email_domain;


-- 8. GROUP BY date part of a timestamp
-- Group users by the calendar date they signed up.
SELECT
    created_at::DATE AS signup_date,
    COUNT(*) AS users_count
FROM users
GROUP BY created_at::DATE
ORDER BY signup_date;


-- 9. GROUPING SETS
-- Return age subtotals, signup-date subtotals, and a grand total.
SELECT
    age,
    created_at::DATE AS signup_date,
    COUNT(*) AS users_count,
    GROUPING(age) AS age_is_total,
    GROUPING(created_at::DATE) AS date_is_total
FROM users
GROUP BY GROUPING SETS (
    (age),
    (created_at::DATE),
    ()
)
ORDER BY age NULLS LAST, signup_date NULLS LAST;


-- 10. ROLLUP
-- Return each age group plus a grand-total row.
SELECT
    age,
    COUNT(*) AS users_count,
    GROUPING(age) AS is_grand_total
FROM users
GROUP BY ROLLUP (age)
ORDER BY GROUPING(age), age;


-- 11. CUBE
-- Return all grouping combinations of age and signup date,
-- including age totals, date totals, and the grand total.
SELECT
    age,
    created_at::DATE AS signup_date,
    COUNT(*) AS users_count,
    GROUPING(age) AS age_is_total,
    GROUPING(created_at::DATE) AS date_is_total
FROM users
GROUP BY CUBE (age, created_at::DATE)
ORDER BY age NULLS LAST, signup_date NULLS LAST;


