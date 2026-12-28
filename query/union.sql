-- Topic: UNION ALL
-- Platform: YugabyteDB (YSQL)
-- Purpose: Combine rows from online and offline orders without removing duplicates.
--
-- Prerequisite:
-- The online_orders and offline_orders tables must exist and contain:
-- order_id, customer_name, total_amount.

SELECT order_id, customer_name, total_amount
FROM online_orders

UNION ALL

SELECT order_id, customer_name, total_amount
FROM offline_orders;

-- Interview notes: UNION vs UNION ALL
--
-- 1. Both SELECT statements must return the same number of columns.
-- 2. Corresponding columns must have compatible data types.
-- 3. Columns must be in the same order.
-- 4. UNION removes duplicate rows.
-- 5. UNION ALL retains duplicate rows and avoids the deduplication step.
--
-- Use UNION ALL when every row from both sources must be retained,
-- such as combining online and offline order records.
--
-- Use UNION when duplicate rows must be eliminated.
