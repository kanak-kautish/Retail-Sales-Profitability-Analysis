
-- ============================================================
-- RETAIL SALES & PROFITABILITY ANALYSIS
-- PHASE 4 - SQL BUSINESS ANALYSIS
-- STEP 4.5 - SQL DATA QUALITY VALIDATION
-- ============================================================

USE retail_sales_profitability;


-- ------------------------------------------------------------
-- A. COMPLETENESS: REQUIRED FIELDS IN ORDERS
-- ------------------------------------------------------------

SELECT
    SUM(order_id IS NULL) AS null_order_id,
    SUM(order_date IS NULL) AS null_order_date,
    SUM(ship_date IS NULL) AS null_ship_date,
    SUM(customer_id IS NULL) AS null_customer_id,
    SUM(customer_name IS NULL) AS null_customer_name,
    SUM(product_id IS NULL) AS null_product_id,
    SUM(product_name IS NULL) AS null_product_name,
    SUM(region IS NULL) AS null_region,
    SUM(category IS NULL) AS null_category,
    SUM(sub_category IS NULL) AS null_sub_category,
    SUM(sales IS NULL) AS null_sales,
    SUM(quantity IS NULL) AS null_quantity,
    SUM(discount IS NULL) AS null_discount,
    SUM(profit IS NULL) AS null_profit
FROM orders_final;


-- ------------------------------------------------------------
-- B. COMPLETENESS: BLANK TEXT VALUES IN ORDERS
-- ------------------------------------------------------------

SELECT
    SUM(TRIM(order_id) = '') AS blank_order_id,
    SUM(TRIM(customer_id) = '') AS blank_customer_id,
    SUM(TRIM(customer_name) = '') AS blank_customer_name,
    SUM(TRIM(product_id) = '') AS blank_product_id,
    SUM(TRIM(product_name) = '') AS blank_product_name,
    SUM(TRIM(region) = '') AS blank_region,
    SUM(TRIM(category) = '') AS blank_category,
    SUM(TRIM(sub_category) = '') AS blank_sub_category,
    SUM(TRIM(segment) = '') AS blank_segment,
    SUM(TRIM(ship_mode) = '') AS blank_ship_mode
FROM orders_final;


-- ------------------------------------------------------------
-- C. COMPLETENESS: RETURNS AND PEOPLE
-- ------------------------------------------------------------

SELECT
    SUM(order_id IS NULL) AS null_order_id,
    SUM(returned IS NULL) AS null_returned,
    SUM(TRIM(order_id) = '') AS blank_order_id,
    SUM(TRIM(returned) = '') AS blank_returned
FROM returns;

SELECT
    SUM(region IS NULL) AS null_region,
    SUM(regional_manager IS NULL) AS null_person,
    SUM(TRIM(region) = '') AS blank_region,
    SUM(TRIM(regional_manager) = '') AS blank_person
FROM people;


-- ------------------------------------------------------------
-- D. UNIQUENESS: ROW IDENTIFIER
-- ------------------------------------------------------------

SELECT
    row_id,
    COUNT(*) AS occurrences
FROM orders_final
GROUP BY row_id
HAVING COUNT(*) > 1
ORDER BY occurrences DESC, row_id;


-- ------------------------------------------------------------
-- E. UNIQUENESS: EXACT DUPLICATE ORDER ROWS
-- ------------------------------------------------------------

SELECT
    order_id,
    order_date,
    ship_date,
    ship_mode,
    customer_id,
    customer_name,
    product_id,
    product_name,
    sales,
    quantity,
    discount,
    profit,
    COUNT(*) AS identical_row_count
FROM orders_final
GROUP BY
    order_id,
    order_date,
    ship_date,
    ship_mode,
    customer_id,
    customer_name,
    product_id,
    product_name,
    sales,
    quantity,
    discount,
    profit
HAVING COUNT(*) > 1
ORDER BY identical_row_count DESC;


-- ------------------------------------------------------------
-- F. UNIQUENESS: RETURNS AND PEOPLE
-- ------------------------------------------------------------

SELECT
    order_id,
    COUNT(*) AS occurrences
FROM returns
GROUP BY order_id
HAVING COUNT(*) > 1
ORDER BY occurrences DESC;

SELECT
    region,
    COUNT(*) AS occurrences
FROM people
GROUP BY region
HAVING COUNT(*) > 1
ORDER BY occurrences DESC;


-- ------------------------------------------------------------
-- G. VALIDITY: NUMERIC VALUES
-- ------------------------------------------------------------

SELECT
    SUM(sales < 0) AS negative_sales_rows,
    SUM(sales = 0) AS zero_sales_rows,
    SUM(quantity <= 0) AS nonpositive_quantity_rows,
    SUM(discount < 0) AS negative_discount_rows,
    SUM(discount > 1) AS discount_above_one_rows,
    SUM(profit IS NOT NULL AND sales = 0) AS profit_with_zero_sales_rows
FROM orders_final;


-- Review negative profit separately.
-- Negative profit may be a legitimate business outcome.

SELECT
    COUNT(*) AS negative_profit_rows,
    SUM(profit) AS total_negative_profit,
    MIN(profit) AS lowest_profit
FROM orders_final
WHERE profit < 0;


-- ------------------------------------------------------------
-- H. VALIDITY: CATEGORICAL VALUES
-- ------------------------------------------------------------

SELECT DISTINCT region
FROM orders_final
ORDER BY region;

SELECT DISTINCT category
FROM orders_final
ORDER BY category;

SELECT DISTINCT sub_category
FROM orders_final
ORDER BY sub_category;

SELECT DISTINCT segment
FROM orders_final
ORDER BY segment;

SELECT DISTINCT ship_mode
FROM orders_final
ORDER BY ship_mode;

SELECT DISTINCT returned
FROM returns
ORDER BY returned;


-- ------------------------------------------------------------
-- I. CONSISTENCY: DATE LOGIC
-- ------------------------------------------------------------

SELECT
    COUNT(*) AS invalid_date_order_rows
FROM orders_final
WHERE ship_date < order_date;

SELECT
    order_id,
    order_date,
    ship_date
FROM orders_final
WHERE ship_date < order_date
ORDER BY order_date
LIMIT 100;


-- ------------------------------------------------------------
-- J. REFERENTIAL CHECKS: RETURNS
-- ------------------------------------------------------------

SELECT
    COUNT(*) AS return_orders_not_found_in_orders
FROM (
    SELECT DISTINCT r.order_id
    FROM returns AS r
    LEFT JOIN (
        SELECT DISTINCT order_id
        FROM orders_final
    ) AS o
        ON r.order_id = o.order_id
    WHERE o.order_id IS NULL
) AS unmatched_returns;


-- ------------------------------------------------------------
-- K. REFERENTIAL CHECKS: REGIONS
-- ------------------------------------------------------------

SELECT DISTINCT o.region AS order_region_without_people_mapping
FROM orders_final AS o
LEFT JOIN people AS p
    ON o.region = p.region
WHERE p.region IS NULL;


-- ============================================================
-- END OF STEP 4.5 - SQL DATA QUALITY VALIDATION
-- ============================================================
