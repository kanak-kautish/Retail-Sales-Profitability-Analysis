
-- ============================================================
-- RETAIL SALES & PROFITABILITY ANALYSIS
-- PHASE 4 - SQL BUSINESS ANALYSIS
-- STEP 4.6 - KEYS & RELATIONSHIPS
-- ============================================================

USE retail_sales_profitability;


-- ------------------------------------------------------------
-- A. INSPECT DECLARED KEYS AND INDEXES
-- ------------------------------------------------------------

SHOW INDEX FROM orders_final;
SHOW INDEX FROM returns;
SHOW INDEX FROM people;


-- ------------------------------------------------------------
-- B. CHECK THE ORDERS ROW IDENTIFIER
-- row_id is expected to identify individual order lines.
-- ------------------------------------------------------------

SELECT
    COUNT(*) AS total_rows,
    COUNT(row_id) AS non_null_row_ids,
    COUNT(DISTINCT row_id) AS distinct_row_ids
FROM orders_final;

SELECT
    row_id,
    COUNT(*) AS occurrences
FROM orders_final
GROUP BY row_id
HAVING row_id IS NULL
    OR COUNT(*) > 1
ORDER BY occurrences DESC, row_id;


-- ------------------------------------------------------------
-- C. UNDERSTAND ORDER ID CARDINALITY
-- One order can contain multiple order lines.
-- ------------------------------------------------------------

SELECT
    COUNT(*) AS order_line_rows,
    COUNT(DISTINCT order_id) AS distinct_orders,
    COUNT(*) - COUNT(DISTINCT order_id) AS rows_beyond_one_per_order
FROM orders_final;

SELECT
    order_id,
    COUNT(*) AS order_line_count
FROM orders_final
GROUP BY order_id
ORDER BY order_line_count DESC, order_id
LIMIT 20;


-- ------------------------------------------------------------
-- D. CHECK RETURNS ORDER ID UNIQUENESS
-- Returns are expected to contain one row per returned order.
-- ------------------------------------------------------------

SELECT
    COUNT(*) AS returns_rows,
    COUNT(order_id) AS non_null_return_order_ids,
    COUNT(DISTINCT order_id) AS distinct_return_order_ids
FROM returns;

SELECT
    order_id,
    COUNT(*) AS occurrences
FROM returns
GROUP BY order_id
HAVING order_id IS NULL
    OR COUNT(*) > 1
ORDER BY occurrences DESC, order_id;


-- ------------------------------------------------------------
-- E. CHECK PEOPLE REGION UNIQUENESS
-- Each region is expected to map to one manager.
-- ------------------------------------------------------------

SELECT
    COUNT(*) AS people_rows,
    COUNT(region) AS non_null_regions,
    COUNT(DISTINCT region) AS distinct_regions
FROM people;

SELECT
    region,
    COUNT(*) AS mapping_rows,
    COUNT(DISTINCT regional_manager) AS distinct_managers
FROM people
GROUP BY region
HAVING region IS NULL
    OR COUNT(*) > 1
ORDER BY region;


-- ------------------------------------------------------------
-- F. CHECK RETURNS -> ORDERS MATCHING
-- Use distinct order IDs to avoid multiplying order lines.
-- ------------------------------------------------------------

SELECT
    COUNT(*) AS distinct_return_orders,
    SUM(
        CASE WHEN o.order_id IS NOT NULL THEN 1 ELSE 0 END
    ) AS return_orders_found_in_orders,
    SUM(
        CASE WHEN o.order_id IS NULL THEN 1 ELSE 0 END
    ) AS return_orders_not_found_in_orders
FROM (
    SELECT DISTINCT order_id
    FROM returns
    WHERE order_id IS NOT NULL
) AS r
LEFT JOIN (
    SELECT DISTINCT order_id
    FROM orders_final
    WHERE order_id IS NOT NULL
) AS o
    ON r.order_id = o.order_id;


-- Show any unmatched return identifiers for investigation.
SELECT DISTINCT
    r.order_id AS unmatched_return_order_id
FROM returns AS r
LEFT JOIN (
    SELECT DISTINCT order_id
    FROM orders_final
    WHERE order_id IS NOT NULL
) AS o
    ON r.order_id = o.order_id
WHERE r.order_id IS NOT NULL
  AND o.order_id IS NULL;


-- ------------------------------------------------------------
-- G. CHECK ORDERS -> PEOPLE REGION MATCHING
-- ------------------------------------------------------------

SELECT
    COUNT(*) AS order_line_rows,
    SUM(
        CASE WHEN p.region IS NOT NULL THEN 1 ELSE 0 END
    ) AS order_lines_with_region_mapping,
    SUM(
        CASE WHEN p.region IS NULL THEN 1 ELSE 0 END
    ) AS order_lines_without_region_mapping
FROM orders_final AS o
LEFT JOIN people AS p
    ON o.region = p.region;


-- List distinct order regions without a manager mapping.
SELECT DISTINCT
    o.region AS unmatched_order_region
FROM orders_final AS o
LEFT JOIN people AS p
    ON o.region = p.region
WHERE p.region IS NULL;


-- ------------------------------------------------------------
-- H. TEST WHETHER THE PEOPLE JOIN MULTIPLIES ORDER LINES
-- Compare original rows with rows after the region join.
-- ------------------------------------------------------------

SELECT
    (SELECT COUNT(*) FROM orders_final) AS original_order_rows,
    COUNT(*) AS rows_after_people_join
FROM orders_final AS o
LEFT JOIN people AS p
    ON o.region = p.region;


-- ------------------------------------------------------------
-- I. SUMMARIZE THE EXPECTED RELATIONSHIP GRAINS
-- ------------------------------------------------------------

SELECT
    'orders_final' AS table_name,
    'order-line level' AS expected_grain
UNION ALL
SELECT
    'returns',
    'returned-order level'
UNION ALL
SELECT
    'people',
    'regional-manager mapping level';


-- ============================================================
-- END OF STEP 4.6 - KEYS & RELATIONSHIPS
-- ============================================================
