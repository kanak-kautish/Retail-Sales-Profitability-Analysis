USE retail_sales_profitability;

-- STEP 4.9A: DATE COVERAGE AND DATE QUALITY

SELECT
    MIN(order_date) AS earliest_order_date,
    MAX(order_date) AS latest_order_date,
    COUNT(*) AS total_order_lines,
    SUM(CASE WHEN order_date IS NULL THEN 1 ELSE 0 END)
        AS null_order_dates,
    COUNT(DISTINCT YEAR(order_date)) AS distinct_order_years
FROM orders_final;

-- STEP 4.9B: YEARLY PERFORMANCE

SELECT
    YEAR(order_date) AS order_year,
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
WHERE order_date IS NOT NULL
GROUP BY YEAR(order_date)
ORDER BY order_year;
 
 -- STEP 4.9C: MONTHLY PERFORMANCE

SELECT
    YEAR(order_date) AS order_year,
    MONTH(order_date) AS order_month,
    DATE_FORMAT(order_date, '%Y-%m') AS year_months,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    SUM(quantity) AS total_quantity,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS profit_margin_pct
FROM orders_final
WHERE order_date IS NOT NULL
GROUP BY
    YEAR(order_date),
    MONTH(order_date),
    DATE_FORMAT(order_date, '%Y-%m')
ORDER BY
    order_year,
    order_month;
    
    -- STEP 4.9D: YEAR-OVER-YEAR CHANGE

WITH yearly_performance AS (
    SELECT
        YEAR(order_date) AS order_year,
        SUM(sales) AS total_sales,
        SUM(profit) AS total_profit,
        SUM(quantity) AS total_quantity,
        COUNT(DISTINCT order_id) AS total_orders
    FROM orders_final
    WHERE order_date IS NOT NULL
    GROUP BY YEAR(order_date)
),
yearly_comparison AS (
    SELECT
        order_year,
        total_sales,
        total_profit,
        total_quantity,
        total_orders,
        LAG(total_sales) OVER (
            ORDER BY order_year
        ) AS previous_year_sales,
        LAG(total_profit) OVER (
            ORDER BY order_year
        ) AS previous_year_profit
    FROM yearly_performance
)
SELECT
    order_year,
    ROUND(total_sales, 2) AS total_sales,
    ROUND(previous_year_sales, 2) AS previous_year_sales,
    ROUND(total_sales - previous_year_sales, 2)
        AS sales_change_amount,
    ROUND(
        (total_sales - previous_year_sales)
        / NULLIF(previous_year_sales, 0) * 100,
        2
    ) AS sales_growth_pct,
    ROUND(total_profit, 2) AS total_profit,
    ROUND(previous_year_profit, 2) AS previous_year_profit,
    ROUND(total_profit - previous_year_profit, 2)
        AS profit_change_amount,
    ROUND(
        (total_profit - previous_year_profit)
        / NULLIF(ABS(previous_year_profit), 0) * 100,
        2
    ) AS profit_change_pct
FROM yearly_comparison
ORDER BY order_year;

-- STEP 4.9E: MONTH-OVER-MONTH CHANGE

WITH monthly_performance AS (
    SELECT
        YEAR(order_date) AS order_year,
        MONTH(order_date) AS order_month,
        SUM(sales) AS total_sales,
        SUM(profit) AS total_profit
    FROM orders_final
    WHERE order_date IS NOT NULL
    GROUP BY
        YEAR(order_date),
        MONTH(order_date)
),
monthly_comparison AS (
    SELECT
        order_year,
        order_month,
        total_sales,
        total_profit,
        LAG(total_sales) OVER (
            ORDER BY order_year, order_month
        ) AS previous_month_sales,
        LAG(total_profit) OVER (
            ORDER BY order_year, order_month
        ) AS previous_month_profit
    FROM monthly_performance
)
SELECT
    order_year,
    order_month,
    ROUND(total_sales, 2) AS total_sales,
    ROUND(previous_month_sales, 2) AS previous_month_sales,
    ROUND(total_sales - previous_month_sales, 2)
        AS sales_change_amount,
    ROUND(
        (total_sales - previous_month_sales)
        / NULLIF(previous_month_sales, 0) * 100,
        2
    ) AS sales_change_pct,
    ROUND(total_profit, 2) AS total_profit,
    ROUND(previous_month_profit, 2) AS previous_month_profit,
    ROUND(total_profit - previous_month_profit, 2)
        AS profit_change_amount
FROM monthly_comparison
ORDER BY order_year, order_month;
   
   