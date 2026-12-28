-- Topic: FULL OUTER JOIN - NULL Value Handling
-- Platform: PostgreSQL / YugabyteDB (YSQL)
--
-- 1. Create tables
CREATE TABLE A (
    n INT
);

CREATE TABLE B (
    n INT
);

-- 2. Insert sample data
INSERT INTO A (n)
VALUES (10), (NULL);

INSERT INTO B (n)
VALUES (10), (NULL);

-- 3. Verify table data
SELECT n FROM A;
SELECT n FROM B;

-- 4. FULL OUTER JOIN using standard equality
SELECT A.n, B.n
FROM A
FULL OUTER JOIN B
    ON A.n = B.n;

-- 5. Expected output:
-- A.n  | B.n
-- -----+-----
-- 10   | 10
-- NULL | NULL
-- NULL | NULL
--
-- The two displayed NULL/NULL rows are separate unmatched rows:
-- one originates from A and the other from B.

-- 6. Explanation
-- * 10 = 10 evaluates to TRUE, so those rows match.
-- * NULL = NULL evaluates to UNKNOWN, not TRUE.
-- * Therefore, NULL values from A and B do not match under "=".
-- * FULL OUTER JOIN returns matching rows and all unmatched rows
--   from both tables. Missing-side columns are filled with NULL.

-- 7. Interview concepts
-- * FULL OUTER JOIN behaviour
-- * NULL handling in SQL
-- * Whether NULL = NULL returns TRUE
-- * How SQL represents unmatched rows

-- 8. Important SQL tip
-- Expression              Result
-- NULL = NULL             UNKNOWN
-- NULL IS NULL            TRUE
-- 10 = 10                 TRUE
--
-- Use IS NOT DISTINCT FROM when NULL values should compare as equal.
SELECT A.n, B.n
FROM A
FULL OUTER JOIN B
    ON A.n IS NOT DISTINCT FROM B.n;

-- This query matches the two NULL values as well, producing:
-- A.n  | B.n
-- -----+-----
-- 10   | 10
-- NULL | NULL

-- 9. Cleanup
DROP TABLE IF EXISTS A;
DROP TABLE IF EXISTS B;
