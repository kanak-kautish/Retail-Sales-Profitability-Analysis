USE retail_sales_profitability;

-- A. Regional performance by category.
SELECT
    region,
    category,
    COUNT(*) AS order_line_count,
    COUNT(DISTINCT order_id) AS distinct_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    SUM(quantity) AS total_quantity,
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
    profit_margin_pct ASC;
    
    -- b
    -- B. Regional performance by sub-category.
SELECT
    region,
    category,
    sub_category,
    COUNT(DISTINCT order_id) AS distinct_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS profit_margin_pct,
    ROUND(AVG(discount) * 100, 2) AS average_discount_pct
FROM orders_final
GROUP BY
    region,
    category,
    sub_category
ORDER BY
    total_profit ASC,
    profit_margin_pct ASC;
    
    -- c --— Discount-band profitability within each category
    
    -- C. Discount-band profitability within each category.
WITH discount_analysis AS (
    SELECT
        category,
        CASE
            WHEN discount = 0 THEN 'A. No discount'
            WHEN discount > 0 AND discount <= 0.20
                THEN 'B. Above 0% to 20%'
            WHEN discount > 0.20 AND discount <= 0.40
                THEN 'C. Above 20% to 40%'
            WHEN discount > 0.40 AND discount <= 0.60
                THEN 'D. Above 40% to 60%'
            WHEN discount > 0.60
                THEN 'E. Above 60%'
            ELSE 'F. Missing or invalid'
        END AS discount_band,
        order_id,
        sales,
        profit,
        quantity
    FROM orders_final
)
SELECT
    category,
    discount_band,
    COUNT(*) AS order_line_count,
    COUNT(DISTINCT order_id) AS distinct_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    SUM(quantity) AS total_quantity,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS profit_margin_pct
FROM discount_analysis
GROUP BY
    category,
    discount_band
ORDER BY
    category,
    discount_band;
    
    -- D. Customer segment performance within each region.
SELECT
    region,
    segment,
    COUNT(DISTINCT customer_id) AS distinct_customers,
    COUNT(DISTINCT order_id) AS distinct_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS profit_margin_pct,
    ROUND(
        SUM(sales) / NULLIF(
            SUM(SUM(sales)) OVER (PARTITION BY region),
            0
        ) * 100,
        2
    ) AS regional_sales_contribution_pct
FROM orders_final
GROUP BY
    region,
    segment
ORDER BY
    region,
    total_sales DESC;
    
    -- E. Return status by region and category.
WITH returned_orders AS (
    SELECT DISTINCT order_id
    FROM returns
    WHERE order_id IS NOT NULL
)
SELECT
    o.region,
    o.category,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT r.order_id) AS returned_orders,
    ROUND(
        COUNT(DISTINCT r.order_id)
        / NULLIF(COUNT(DISTINCT o.order_id), 0) * 100,
        2
    ) AS return_rate_pct,
    ROUND(SUM(o.sales), 2) AS recorded_sales,
    ROUND(SUM(o.profit), 2) AS recorded_profit,
    ROUND(
        SUM(o.profit) / NULLIF(SUM(o.sales), 0) * 100,
        2
    ) AS recorded_profit_margin_pct
FROM orders_final o
LEFT JOIN returned_orders r
    ON o.order_id = r.order_id
GROUP BY
    o.region,
    o.category
ORDER BY
    return_rate_pct DESC,
    recorded_profit_margin_pct ASC;
    
    
    
WITH regional_category AS (
    SELECT
        region,
        category,
        SUM(sales) AS total_sales,
        SUM(profit) AS total_profit,
        SUM(profit) / NULLIF(SUM(sales), 0) * 100
            AS profit_margin_pct
    FROM orders_final
    GROUP BY region, category
),
ranked_combinations AS (
    SELECT
        rc.*,
        ROW_NUMBER() OVER (
            ORDER BY total_sales
        ) AS sales_row,
        ROW_NUMBER() OVER (
            ORDER BY profit_margin_pct
        ) AS margin_row,
        COUNT(*) OVER () AS combination_count
    FROM regional_category rc
),
median_values AS (
    SELECT
        AVG(total_sales) AS median_combination_sales,
        AVG(profit_margin_pct) AS median_combination_margin
    FROM ranked_combinations
    WHERE sales_row IN (
        FLOOR((combination_count + 1) / 2),
        FLOOR((combination_count + 2) / 2)
    )
),
median_margin AS (
    SELECT
        AVG(profit_margin_pct) AS median_combination_margin
    FROM ranked_combinations
    WHERE margin_row IN (
        FLOOR((combination_count + 1) / 2),
        FLOOR((combination_count + 2) / 2)
    )
)
SELECT
    rc.region,
    rc.category,
    ROUND(rc.total_sales, 2) AS total_sales,
    ROUND(rc.total_profit, 2) AS total_profit,
    ROUND(rc.profit_margin_pct, 2) AS profit_margin_pct,
    ROUND(mv.median_combination_sales, 2)
        AS median_combination_sales,
    ROUND(mm.median_combination_margin, 2)
        AS median_combination_margin
FROM ranked_combinations rc
CROSS JOIN median_values mv
CROSS JOIN median_margin mm
WHERE rc.total_sales > mv.median_combination_sales
  AND rc.profit_margin_pct < mm.median_combination_margin
ORDER BY rc.total_profit ASC;
