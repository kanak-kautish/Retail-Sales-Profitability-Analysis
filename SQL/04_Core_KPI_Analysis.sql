USE retail_sales_profitability;

-- STEP 4.8A: CORE BUSINESS KPI SUMMARY

SELECT
    COUNT(*) AS total_order_lines,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers,
    COUNT(DISTINCT product_id) AS total_products,
    SUM(quantity) AS total_quantity,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS profit_margin_pct,
    ROUND(
        SUM(sales) / NULLIF(COUNT(DISTINCT order_id), 0),
        2
    ) AS average_order_value,
    ROUND(
        SUM(profit) / NULLIF(COUNT(DISTINCT order_id), 0),
        2
    ) AS average_profit_per_order,
    ROUND(
        SUM(quantity) / NULLIF(COUNT(DISTINCT order_id), 0),
        2
    ) AS average_units_per_order
FROM orders_final;



-- STEP 4.8B: PROFIT MARGIN VALIDATION

SELECT
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0),
        6
    ) AS profit_margin_ratio,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS profit_margin_pct
FROM orders_final;


-- STEP 4.8C: AVERAGE ORDER VALUE VALIDATION

SELECT
    ROUND(SUM(sales), 2) AS total_sales,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(
        SUM(sales) / NULLIF(COUNT(DISTINCT order_id), 0),
        2
    ) AS average_order_value
FROM orders_final;

-- STEP 4.8D: ORDER-LEVEL KPI VALIDATION

SELECT
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(profit), 2) AS total_profit,
    SUM(quantity) AS total_quantity,
    ROUND(
        SUM(profit) / NULLIF(COUNT(DISTINCT order_id), 0),
        2
    ) AS average_profit_per_order,
    ROUND(
        SUM(quantity) / NULLIF(COUNT(DISTINCT order_id), 0),
        2
    ) AS average_units_per_order
FROM orders_final;