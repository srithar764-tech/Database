-- SQL Interview Question: Nth Highest DISTINCT Salary WITHOUT Window Functions
-- Compatible with PostgreSQL and YugabyteDB (YSQL).
-- Sample table: sal(name, salary)
-- Sample rows: ('ash', 90000), ('kan', 70000), ('pri', 150000)
-- N = 3; expected employee: kan | 70000
--
-- Method 1: DISTINCT + ORDER BY + LIMIT + OFFSET
-- Change OFFSET to N - 1.
SELECT name, salary
FROM sal
WHERE salary = (
    SELECT DISTINCT salary
    FROM sal
    ORDER BY salary DESC
    LIMIT 1 OFFSET 2
);

-- Method 2: Nested MAX() (hard-coded for N = 3)
SELECT name, salary
FROM sal
WHERE salary = (
    SELECT MAX(salary)
    FROM sal
    WHERE salary < (
        SELECT MAX(salary)
        FROM sal
        WHERE salary < (
            SELECT MAX(salary)
            FROM sal
        )
    )
);

-- Method 3: Correlated subquery
-- Exactly two distinct salary values must be greater than the current salary.
SELECT s1.name, s1.salary
FROM sal AS s1
WHERE (
    SELECT COUNT(DISTINCT s2.salary)
    FROM sal AS s2
    WHERE s2.salary > s1.salary
) = 2;

-- Method 4: SELF JOIN + GROUP BY
-- Equal salaries receive the same rank because DISTINCT is used.
WITH salary_rank AS (
    SELECT
        s1.name,
        s1.salary,
        COUNT(DISTINCT s2.salary) AS salary_rank
    FROM sal AS s1
    LEFT JOIN sal AS s2
        ON s1.salary <= s2.salary
    GROUP BY s1.name, s1.salary
)
SELECT name, salary
FROM salary_rank
WHERE salary_rank = 3;

-- Interview notes:
-- * Methods 1, 3 and 4 can be adapted to arbitrary N by replacing 2/3
--   with N - 1 / N as appropriate.
-- * Nested MAX() above is specifically written for N = 3.
-- * If multiple employees share the Nth-highest salary, all are returned.
-- * DISTINCT salary ranking differs from ranking employee rows.
