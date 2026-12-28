-- Topic: UNION ALL
-- Purpose: Combine rows from online and offline orders.
-- YugabyteDB: Run in YSQL. Create/populate the sample tables before executing.

SELECT order_id, customer_name, total_amount
FROM online_orders

UNION ALL

SELECT order_id, customer_name, total_amount
FROM offline_orders;

-- Interview notes: UNION vs UNION ALL
-- 1. Both SELECT statements must return the same number of columns.
-- 2. Corresponding columns must have compatible data types.
-- 3. Columns must appear in the same order.
-- 4. UNION removes duplicate rows.
-- 5. UNION ALL retains duplicate rows and generally avoids the deduplication
--    work required by UNION.
--
-- Practical example:
-- Use UNION ALL when combining order records from two sources and every
-- source row must be retained. Use UNION when duplicate elimination is required.
