-- SQL Interview Guide: Find the Nth Highest DISTINCT Salary
-- Compatible with PostgreSQL and YugabyteDB (YSQL).
-- Target: 3rd highest distinct salary = 70000.
--
-- Sample data:
-- name | salary
-- ash  |  90000
-- kan  |  70000
-- pri  | 150000
--
-- Assumes the sal table has already been created and populated.

-- Method 1: DISTINCT + ORDER BY + LIMIT + OFFSET
-- OFFSET is N - 1. For N = 3, skip the first two distinct salaries.
SELECT DISTINCT salary
FROM sal
ORDER BY salary DESC
LIMIT 1 OFFSET 2;

-- Method 2: Nested MAX()
-- Finds the 3rd highest distinct salary by successively finding
-- the next lower maximum. This is specific to N = 3 and is not
-- a practical pattern for an arbitrary N.
SELECT MAX(salary) AS nth_highest_salary
FROM sal
WHERE salary < (
    SELECT MAX(salary)
    FROM sal
    WHERE salary < (
        SELECT MAX(salary)
        FROM sal
    )
);

-- Method 3: Correlated subquery
-- A salary is 3rd highest when exactly two distinct salaries
-- are greater than it.
SELECT DISTINCT s1.salary
FROM sal AS s1
WHERE (
    SELECT COUNT(DISTINCT s2.salary)
    FROM sal AS s2
    WHERE s2.salary > s1.salary
) = 2;

-- Method 4: SELF JOIN + GROUP BY
-- COUNT(DISTINCT) ensures equal salaries share the same rank.
SELECT
    s1.salary,
    COUNT(DISTINCT s2.salary) AS salary_rank
FROM sal AS s1
LEFT JOIN sal AS s2
    ON s1.salary <= s2.salary
GROUP BY s1.salary
HAVING COUNT(DISTINCT s2.salary) = 3;

-- Method 5: CTE + DENSE_RANK()
-- DENSE_RANK assigns the same rank to duplicate salaries
-- and does not leave gaps in the ranking.
WITH ranked_salary AS (
    SELECT
        salary,
        DENSE_RANK() OVER (
            ORDER BY salary DESC
        ) AS salary_rank
    FROM sal
)
SELECT DISTINCT salary
FROM ranked_salary
WHERE salary_rank = 3;

-- Expected result for all five methods:
-- nth_highest_salary | salary
--                  3 | 70000
--
-- Interview notes:
-- 1. DISTINCT + OFFSET is concise for PostgreSQL/YSQL when only
--    the salary value is required.
-- 2. DENSE_RANK() is the clearest general ranking solution.
-- 3. SELF JOIN and correlated subquery approaches demonstrate
--    relational and aggregate-query reasoning.
-- 4. Nested MAX() is hard-coded for the 3rd highest salary.
-- 5. Clarify whether the requirement is the Nth highest DISTINCT
--    salary or the Nth employee row ordered by salary.
--
-- Duplicate-salary challenge:
-- If two employees have the same highest salary, both share
-- the same DENSE_RANK rank. The next lower distinct salary
-- receives rank 2.
