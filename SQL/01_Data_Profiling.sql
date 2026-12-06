
-- ============================================================
-- RETAIL SALES & PROFITABILITY ANALYSIS
-- PHASE 4 - SQL BUSINESS ANALYSIS
-- STEP 4.4 - SQL DATA PROFILING
--
-- PURPOSE:
-- Examine the structure, size, distinct values, date ranges,
-- numeric distributions, categorical values, and NULL values
-- across the project datasets before detailed analysis.
-- ============================================================

USE retail_sales_profitability;


-- ------------------------------------------------------------
-- A. TABLE SIZE PROFILING
-- ------------------------------------------------------------

SELECT
    'orders_final' AS table_name,
    COUNT(*) AS total_rows
FROM orders_final

UNION ALL

SELECT
    'returns' AS table_name,
    COUNT(*) AS total_rows
FROM returns

UNION ALL

SELECT
    'people' AS table_name,
    COUNT(*) AS total_rows
FROM people;


-- ------------------------------------------------------------
-- B. ORDERS: DISTINCT BUSINESS ENTITIES
-- ------------------------------------------------------------

SELECT
    COUNT(*) AS order_line_rows,
    COUNT(DISTINCT order_id) AS distinct_orders,
    COUNT(DISTINCT customer_id) AS distinct_customers,
    COUNT(DISTINCT product_id) AS distinct_products,
    COUNT(DISTINCT category) AS distinct_categories,
    COUNT(DISTINCT sub_category) AS distinct_sub_categories,
    COUNT(DISTINCT region) AS distinct_regions,
    COUNT(DISTINCT segment) AS distinct_segments,
    COUNT(DISTINCT ship_mode) AS distinct_ship_modes
FROM orders_final;


-- ------------------------------------------------------------
-- C. ORDERS: DATE RANGE PROFILING
-- ------------------------------------------------------------

SELECT
    MIN(order_date) AS earliest_order_date,
    MAX(order_date) AS latest_order_date,
    MIN(ship_date) AS earliest_ship_date,
    MAX(ship_date) AS latest_ship_date
FROM orders_final;


-- ------------------------------------------------------------
-- D. ORDERS: NUMERIC PROFILING
-- ------------------------------------------------------------

SELECT
    MIN(sales) AS minimum_sales,
    MAX(sales) AS maximum_sales,
    AVG(sales) AS average_sales,
    SUM(sales) AS total_sales,

    MIN(profit) AS minimum_profit,
    MAX(profit) AS maximum_profit,
    AVG(profit) AS average_profit,
    SUM(profit) AS total_profit,

    MIN(quantity) AS minimum_quantity,
    MAX(quantity) AS maximum_quantity,
    AVG(quantity) AS average_quantity,
    SUM(quantity) AS total_quantity,

    MIN(discount) AS minimum_discount,
    MAX(discount) AS maximum_discount,
    AVG(discount) AS average_discount
FROM orders_final;


-- ------------------------------------------------------------
-- E. ORDERS: CATEGORICAL VALUE PROFILING
-- ------------------------------------------------------------

SELECT
    region,
    COUNT(*) AS row_count
FROM orders_final
GROUP BY region
ORDER BY row_count DESC;

SELECT
    category,
    COUNT(*) AS row_count
FROM orders_final
GROUP BY category
ORDER BY row_count DESC;

SELECT
    sub_category,
    COUNT(*) AS row_count
FROM orders_final
GROUP BY sub_category
ORDER BY row_count DESC;

SELECT
    segment,
    COUNT(*) AS row_count
FROM orders_final
GROUP BY segment
ORDER BY row_count DESC;

SELECT
    ship_mode,
    COUNT(*) AS row_count
FROM orders_final
GROUP BY ship_mode
ORDER BY row_count DESC;


-- ------------------------------------------------------------
-- F. RETURNS: VALUE PROFILING
-- ------------------------------------------------------------

SELECT
    COUNT(*) AS returns_rows,
    COUNT(DISTINCT order_id) AS distinct_returned_orders
FROM returns;

SELECT
    returned,
    COUNT(*) AS row_count
FROM returns
GROUP BY returned
ORDER BY row_count DESC;


-- ------------------------------------------------------------
-- G. PEOPLE: VALUE PROFILING
-- ------------------------------------------------------------

SELECT
    COUNT(*) AS people_rows,
    COUNT(DISTINCT region) AS distinct_regions,
    COUNT(DISTINCT regional_manager) AS distinct_regional_managers
FROM people;

SELECT
    region,
    regional_manager
FROM people
ORDER BY region;


-- ------------------------------------------------------------
-- H. INITIAL NULL PROFILING
-- ------------------------------------------------------------

SELECT
    COALESCE(SUM(order_id IS NULL), 0) AS null_order_id,
    COALESCE(SUM(order_date IS NULL), 0) AS null_order_date,
    COALESCE(SUM(ship_date IS NULL), 0) AS null_ship_date,
    COALESCE(SUM(customer_id IS NULL), 0) AS null_customer_id,
    COALESCE(SUM(product_id IS NULL), 0) AS null_product_id,
    COALESCE(SUM(region IS NULL), 0) AS null_region,
    COALESCE(SUM(sales IS NULL), 0) AS null_sales,
    COALESCE(SUM(profit IS NULL), 0) AS null_profit,
    COALESCE(SUM(quantity IS NULL), 0) AS null_quantity,
    COALESCE(SUM(discount IS NULL), 0) AS null_discount
FROM orders_final;

SELECT
    COALESCE(SUM(order_id IS NULL), 0) AS null_order_id,
    COALESCE(SUM(returned IS NULL), 0) AS null_returned
FROM returns;

SELECT
    COALESCE(SUM(region IS NULL), 0) AS null_region,
    COALESCE(SUM(regional_manager IS NULL), 0) AS null_person
FROM people;


-- ============================================================
-- END OF STEP 4.4 - SQL DATA PROFILING
-- ============================================================
