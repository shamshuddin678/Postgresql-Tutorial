-- Table used: users

-- 1. EQUAL (=)
SELECT * FROM users
WHERE age = 24;


-- 2. GREATER THAN (>)
SELECT * FROM users
WHERE age > 20;


-- 3. LESS THAN (<)
SELECT * FROM users
WHERE age < 20;


-- 4. GREATER THAN OR EQUAL TO (>=)
SELECT * FROM users
WHERE age >= 20;


-- 5. LESS THAN OR EQUAL TO (<=)
SELECT * FROM users
WHERE age <= 20;


-- 6. NOT EQUAL (<>)
SELECT * FROM users
WHERE age <> 20;

-- != is also accepted by PostgreSQL as not equal.
SELECT * FROM users
WHERE age != 20;


-- 7. AND

SELECT * FROM users
WHERE age >= 20
  AND display_name = 'harry bhai';


-- 8. OR

SELECT * FROM users
WHERE display_name = 'raju'
   OR age = 24;


-- 9. IN
SELECT * FROM users
WHERE age IN (19, 20, 24);

-- IN can also be used with text values.
SELECT * FROM users
WHERE display_name IN ('raju', 'harry bhai');


-- 10. BETWEEN
SELECT * FROM users
WHERE age BETWEEN 19 AND 24;

-- Equivalent condition:
-- WHERE age >= 19 AND age <= 24;


-- 11. LIKE
-- % means any sequence of zero or more characters.
-- Find names beginning with 'h'.
SELECT * FROM users
WHERE display_name LIKE 'h%';

-- Find names ending with 'i'.
SELECT * FROM users
WHERE display_name LIKE '%i';

-- Find names containing 'ox'.
SELECT * FROM users
WHERE display_name LIKE '%ox%';

-- _ means exactly one character.
-- Find names with 'a' as the second character.
SELECT * FROM users
WHERE display_name LIKE '_a%';


-- 12. IS NULL
-- Find users whose email is NULL.
SELECT * FROM users
WHERE email IS NULL;

-- Find users whose email is not NULL.
SELECT * FROM users
WHERE email IS NOT NULL;


-- 13. NOT
-- NOT reverses a condition.
-- Find users who are NOT aged 20 or older (therefore, under 20).
SELECT * FROM users
WHERE NOT (age >= 20);

-- Find users whose names are NOT 'raju'.
SELECT * FROM users
WHERE NOT (display_name = 'raju');


-- 14. COMBINING OPERATORS
-- Find users aged 20 or older whose name starts with 'h' or 'p'.
SELECT * FROM users
WHERE age >= 20
  AND (display_name LIKE 'h%' OR display_name LIKE 'p%');


-- 15.CASE-INSENSITIVE LIKE (ILIKE)
-- find names beginning with 'H' or 'h'.
SELECT * FROM users
WHERE display_name ILIKE 'h%';

