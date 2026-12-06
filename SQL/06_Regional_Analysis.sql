USE retail_sales_profitability;

-- STEP 4.10A: OVERALL REGIONAL PERFORMANCE

SELECT
    region,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    SUM(quantity) AS total_quantity,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS profit_margin_pct
FROM orders_final
GROUP BY region
ORDER BY total_sales DESC;

-- STEP 4.10B: REGIONAL CONTRIBUTION

WITH regional_performance AS (
    SELECT
        region,
        SUM(sales) AS total_sales,
        SUM(profit) AS total_profit
    FROM orders_final
    GROUP BY region
),
overall_performance AS (
    SELECT
        SUM(sales) AS overall_sales,
        SUM(profit) AS overall_profit
    FROM orders_final
)
SELECT
    r.region,
    ROUND(r.total_sales, 2) AS total_sales,
    ROUND(
        r.total_sales / NULLIF(o.overall_sales, 0) * 100,
        2
    ) AS sales_contribution_pct,
    ROUND(r.total_profit, 2) AS total_profit,
    ROUND(
        r.total_profit / NULLIF(o.overall_profit, 0) * 100,
        2
    ) AS profit_contribution_pct
FROM regional_performance r
CROSS JOIN overall_performance o
ORDER BY r.total_sales DESC;

-- STEP 4.10C: REGIONAL PROFITABILITY RANKING

SELECT
    region,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS profit_margin_pct,
    RANK() OVER (
        ORDER BY
            SUM(profit) / NULLIF(SUM(sales), 0) DESC
    ) AS margin_rank
FROM orders_final
GROUP BY region
ORDER BY margin_rank, region;

-- STEP 4.10D: REGIONAL YEARLY TREND

SELECT
    YEAR(order_date) AS order_year,
    region,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS profit_margin_pct
FROM orders_final
WHERE order_date IS NOT NULL
GROUP BY
    YEAR(order_date),
    region
ORDER BY
    order_year,
    region;
    
    -- STEP 4.10E: REGIONAL CATEGORY PERFORMANCE

SELECT
    region,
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
GROUP BY
    region,
    category
ORDER BY
    region,
    total_profit ASC;
    
    -- STEP 4.10F: REGIONAL CUSTOMER CONTRIBUTION

SELECT
    region,
    COUNT(DISTINCT customer_id) AS total_customers,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(sales) / NULLIF(COUNT(DISTINCT customer_id), 0),
        2
    ) AS sales_per_customer,
    ROUND(
        SUM(profit) / NULLIF(COUNT(DISTINCT customer_id), 0),
        2
    ) AS profit_per_customer
FROM orders_final
GROUP BY region
ORDER BY total_sales DESC;