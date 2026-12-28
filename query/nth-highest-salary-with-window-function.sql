-- SQL Interview Question: Nth Highest DISTINCT Salary WITH Window Functions
-- Compatible with PostgreSQL and YugabyteDB (YSQL).
-- Sample table: sal(name, salary)
-- Sample rows: ('ash', 90000), ('kan', 70000), ('pri', 150000)
-- N = 3; expected employee: kan | 70000

-- Method 1: DENSE_RANK()
-- DENSE_RANK assigns the same rank to equal salaries and does not leave gaps.
WITH ranked_salary AS (
    SELECT
        name,
        salary,
        DENSE_RANK() OVER (ORDER BY salary DESC) AS salary_rank
    FROM sal
)
SELECT name, salary
FROM ranked_salary
WHERE salary_rank = 3
ORDER BY name;

-- To find another Nth-highest distinct salary, change salary_rank = 3
-- to the required rank.
--
-- Interview distinction:
-- DENSE_RANK() finds the Nth distinct salary.
-- ROW_NUMBER() ranks individual rows and can split employees with equal salaries.
-- RANK() gives ties the same rank but leaves gaps after ties, so it does not
-- represent consecutive distinct-salary positions.
--
-- If two employees share the highest salary, both receive DENSE_RANK = 1;
-- the next lower distinct salary receives DENSE_RANK = 2.
