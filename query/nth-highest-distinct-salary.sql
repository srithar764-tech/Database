-- SQL Interview Question: Find the Nth Highest DISTINCT Salary
-- Approach: SELF JOIN + CTE (without window functions)
-- Change the value in the final WHERE clause to select a different N.

-- 1. Create the sample table
CREATE TABLE sal (
    name VARCHAR(50),
    salary INT
);

-- 2. Insert sample data
INSERT INTO sal (name, salary)
VALUES
    ('ash', 90000),
    ('kan', 70000),
    ('pri', 150000);

-- 3. Find the 3rd highest distinct salary
WITH salary_rank AS (
    SELECT
        s1.name,
        s1.salary,
        COUNT(DISTINCT s2.salary) AS salary_rank
    FROM sal AS s1
    LEFT JOIN sal AS s2
        ON s1.salary <= s2.salary
    GROUP BY
        s1.name,
        s1.salary
)
SELECT
    name,
    salary
FROM salary_rank
WHERE salary_rank = 3;

-- Expected output:
-- name | salary
-- kan  | 70000

-- How it works:
-- 1. Join sal to itself using aliases s1 and s2.
-- 2. For each s1 row, match salaries greater than or equal to s1.salary.
-- 3. COUNT(DISTINCT s2.salary) gives the descending rank of that distinct salary.
-- 4. Filter for rank 3 to return the third-highest distinct salary.
--
-- DISTINCT is important: employees with equal salaries share the same rank.
-- To find another position, change salary_rank = 3 to salary_rank = N.
--
-- Interview challenge:
-- What is returned when N = 2?
-- What happens when two employees share the highest salary?
--
-- Optional cleanup:
-- DROP TABLE sal;
