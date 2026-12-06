
USE retail_sales_profitability;

-- =========================================================
-- STEP 4.17: EXCEL <-> SQL RECONCILIATION
-- Purpose: Compare SQL results with Phase 3 Excel analysis.
-- Source table: orders_final
-- Returns table: returns
-- No data is modified by this script.
-- =========================================================


-- R1. Overall KPI reconciliation
-- Compare with the Phase 3 Excel KPI summary.

SELECT
    COUNT(*) AS order_line_count,
    ROUND(SUM(sales), 4) AS total_sales,
    ROUND(SUM(profit), 4) AS total_profit,
    SUM(quantity) AS total_quantity,
    ROUND(
        100 * SUM(profit) / NULLIF(SUM(sales), 0),
        4
    ) AS profit_margin_pct,
    COUNT(DISTINCT order_id) AS distinct_orders,
    COUNT(DISTINCT customer_id) AS distinct_customers,
    COUNT(DISTINCT product_id) AS distinct_products
FROM orders_final;


-- R2. Yearly KPI reconciliation
-- Compare sales, profit, and quantity by year with Excel.

SELECT
    YEAR(order_date) AS order_year,
    COUNT(*) AS order_line_count,
    ROUND(SUM(sales), 4) AS total_sales,
    ROUND(SUM(profit), 4) AS total_profit,
    SUM(quantity) AS total_quantity,
    COUNT(DISTINCT order_id) AS distinct_orders,
    ROUND(
        100 * SUM(profit) / NULLIF(SUM(sales), 0),
        4
    ) AS profit_margin_pct
FROM orders_final
GROUP BY YEAR(order_date)
ORDER BY order_year;


-- R3. Regional KPI reconciliation
-- Margin is calculated from aggregate profit / aggregate sales,
-- not by summing or averaging row-level margin percentages.

SELECT
    region,
    ROUND(SUM(sales), 4) AS total_sales,
    ROUND(SUM(profit), 4) AS total_profit,
    SUM(quantity) AS total_quantity,
    COUNT(DISTINCT order_id) AS distinct_orders,
    ROUND(
        100 * SUM(profit) / NULLIF(SUM(sales), 0),
        5
    ) AS profit_margin_pct
FROM orders_final
GROUP BY region
ORDER BY region;


-- R4. Category and sub-category reconciliation
-- Use this to verify product profitability, including Bookcases.

SELECT
    category,
    sub_category,
    ROUND(SUM(sales), 4) AS total_sales,
    ROUND(SUM(profit), 4) AS total_profit,
    SUM(quantity) AS total_quantity,
    ROUND(
        100 * SUM(profit) / NULLIF(SUM(sales), 0),
        5
    ) AS profit_margin_pct
FROM orders_final
GROUP BY category, sub_category
ORDER BY category, sub_category;


-- R5. Return-count reconciliation
-- The returns table is order-level, while orders_final is
-- order-line-level. Count distinct order IDs to avoid
-- counting an order more than once.

SELECT
    COUNT(*) AS return_table_rows,
    COUNT(DISTINCT order_id) AS distinct_return_order_ids
FROM returns;


-- R6. Return IDs matched to orders
-- Identifies return IDs that do not appear in orders_final.

SELECT
    COUNT(DISTINCT r.order_id) AS distinct_return_order_ids,
    COUNT(DISTINCT o.order_id) AS matched_order_ids
FROM returns AS r
LEFT JOIN (
    SELECT DISTINCT order_id
    FROM orders_final
) AS o
    ON r.order_id = o.order_id;


-- R7. Bookcases reconciliation
-- Verify the previously observed loss-making sub-category.

SELECT
    category,
    sub_category,
    ROUND(SUM(sales), 4) AS total_sales,
    ROUND(SUM(profit), 4) AS total_profit,
    ROUND(
        100 * SUM(profit) / NULLIF(SUM(sales), 0),
        5
    ) AS profit_margin_pct
FROM orders_final
WHERE sub_category = 'Bookcases'
GROUP BY category, sub_category;


-- R8. Dataset-level date coverage
-- Use this to identify any date filter or date-grouping mismatch.

SELECT
    MIN(order_date) AS earliest_order_date,
    MAX(order_date) AS latest_order_date,
    COUNT(*) AS order_line_count,
    SUM(CASE WHEN order_date IS NULL THEN 1 ELSE 0 END)
        AS null_order_date_count
FROM orders_final;
