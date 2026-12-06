USE retail_sales_profitability;

-- STEP 4.11A: CATEGORY PERFORMANCE

SELECT
    category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    SUM(quantity) AS total_quantity,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS profit_margin_pct
FROM orders_final
GROUP BY category
ORDER BY total_sales DESC;

-- STEP 4.11B: SUB-CATEGORY PERFORMANCE

SELECT
    category,
    sub_category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    SUM(quantity) AS total_quantity,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS profit_margin_pct
FROM orders_final
GROUP BY
    category,
    sub_category
ORDER BY total_profit DESC;

-- STEP 4.11C: PRODUCT-LEVEL PERFORMANCE

SELECT
    product_id,
    product_name,
    category,
    sub_category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    SUM(quantity) AS total_quantity,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS profit_margin_pct
FROM orders_final
GROUP BY
    product_id,
    product_name,
    category,
    sub_category
ORDER BY total_sales DESC;

-- STEP 4.11D: TOP 10 PRODUCTS BY SALES

SELECT
    product_id,
    product_name,
    category,
    sub_category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS profit_margin_pct
FROM orders_final
GROUP BY
    product_id,
    product_name,
    category,
    sub_category
ORDER BY total_sales DESC
LIMIT 10;

-- STEP 4.11E: TOP 10 PRODUCTS BY PROFIT

SELECT
    product_id,
    product_name,
    category,
    sub_category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    SUM(quantity) AS total_quantity,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS profit_margin_pct
FROM orders_final
GROUP BY
    product_id,
    product_name,
    category,
    sub_category
ORDER BY total_profit DESC
LIMIT 10;

-- STEP 4.11F: LOSS-MAKING PRODUCTS(negative profit)

SELECT
    product_id,
    product_name,
    category,
    sub_category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    SUM(quantity) AS total_quantity,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS profit_margin_pct
FROM orders_final
GROUP BY
    product_id,
    product_name,
    category,
    sub_category
HAVING SUM(profit) < 0
ORDER BY total_profit ASC;

-- STEP 4.11G: SALES VS PROFITABILITY

SELECT
    product_id,
    product_name,
    category,
    sub_category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS profit_margin_pct
FROM orders_final
GROUP BY
    product_id,
    product_name,
    category,
    sub_category
HAVING SUM(sales) > 0
ORDER BY
    profit_margin_pct ASC,
    total_sales DESC;
    
    -- STEP 4.11H: PRODUCT CONTRIBUTION

WITH product_performance AS (
    SELECT
        product_id,
        product_name,
        category,
        sub_category,
        SUM(sales) AS total_sales,
        SUM(profit) AS total_profit
    FROM orders_final
    GROUP BY
        product_id,
        product_name,
        category,
        sub_category
),
overall_performance AS (
    SELECT
        SUM(sales) AS overall_sales,
        SUM(profit) AS overall_profit
    FROM orders_final
)
SELECT
    p.product_id,
    p.product_name,
    p.category,
    p.sub_category,
    ROUND(p.total_sales, 2) AS total_sales,
    ROUND(
        p.total_sales / NULLIF(o.overall_sales, 0) * 100,
        2
    ) AS sales_contribution_pct,
    ROUND(p.total_profit, 2) AS total_profit,
    ROUND(
        p.total_profit / NULLIF(o.overall_profit, 0) * 100,
        2
    ) AS profit_contribution_pct
FROM product_performance p
CROSS JOIN overall_performance o
ORDER BY p.total_sales DESC;

