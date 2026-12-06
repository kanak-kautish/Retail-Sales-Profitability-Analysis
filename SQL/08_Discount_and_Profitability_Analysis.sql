USE retail_sales_profitability;

-- A1. Check the overall discount range and distribution.
SELECT
    MIN(discount) AS minimum_discount,
    MAX(discount) AS maximum_discount,
    AVG(discount) AS average_line_discount,
    COUNT(*) AS order_line_count,
    SUM(CASE WHEN discount IS NULL THEN 1 ELSE 0 END)
        AS null_discount_count,
    SUM(CASE
            WHEN discount < 0 OR discount > 1 THEN 1
            ELSE 0
        END) AS out_of_range_discount_count
FROM orders_final;

-- A2. Inspect each distinct discount value.
SELECT
    discount,
    COUNT(*) AS order_line_count,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS profit_margin_pct
FROM orders_final
GROUP BY discount
ORDER BY discount;

-- B — Compare performance across discount bands
WITH discount_analysis AS (
    SELECT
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
        quantity,
        discount
    FROM orders_final
)
SELECT
    discount_band,
    COUNT(*) AS order_line_count,
    COUNT(DISTINCT order_id) AS distinct_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    SUM(quantity) AS total_quantity,
    ROUND(AVG(discount) * 100, 2) AS average_discount_pct,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS profit_margin_pct
FROM discount_analysis
GROUP BY discount_band
ORDER BY discount_band;
  
  -- C — Analyse discount and profitability by category and sub-category
  SELECT
    category,
    sub_category,
    COUNT(*) AS order_line_count,
    COUNT(DISTINCT order_id) AS distinct_orders,
    ROUND(AVG(discount) * 100, 2) AS average_discount_pct,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS profit_margin_pct
FROM orders_final
GROUP BY
    category,
    sub_category
ORDER BY
    profit_margin_pct ASC,
    total_profit ASC;
    
     -- D — Compare discount patterns across regions
     SELECT
    region,
    COUNT(*) AS order_line_count,
    COUNT(DISTINCT order_id) AS distinct_orders,
    ROUND(AVG(discount) * 100, 2) AS average_discount_pct,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS profit_margin_pct,
    SUM(
        CASE WHEN profit < 0 THEN 1 ELSE 0 END
    ) AS loss_making_order_lines
FROM orders_final
GROUP BY region
ORDER BY profit_margin_pct ASC;
 
  -- E — Identify products with high average discounts and negative profit
  SELECT
    product_id,
    product_name,
    category,
    sub_category,
    COUNT(*) AS order_line_count,
    COUNT(DISTINCT order_id) AS distinct_orders,
    ROUND(AVG(discount) * 100, 2) AS average_discount_pct,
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
HAVING
    AVG(discount) >= 0.30
    AND SUM(profit) < 0
ORDER BY
    total_profit ASC;
    
    -- F — Measure the share of loss-making lines by discount band
    WITH discount_lines AS (
    SELECT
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
        profit
    FROM orders_final
)
SELECT
    discount_band,
    COUNT(*) AS order_line_count,
    SUM(CASE WHEN profit < 0 THEN 1 ELSE 0 END)
        AS loss_making_lines,
    ROUND(
        SUM(CASE WHEN profit < 0 THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0) * 100,
        2
    ) AS loss_making_line_pct,
    ROUND(SUM(profit), 2) AS total_profit
FROM discount_lines
GROUP BY discount_band
ORDER BY discount_band;

 -- G — Compare product sales contribution with profitability
 WITH product_performance AS (
    SELECT
        product_id,
        product_name,
        category,
        sub_category,
        SUM(sales) AS total_sales,
        SUM(profit) AS total_profit,
        AVG(discount) AS average_discount
    FROM orders_final
    GROUP BY
        product_id,
        product_name,
        category,
        sub_category
),
overall_sales AS (
    SELECT SUM(sales) AS all_product_sales
    FROM orders_final
)
SELECT
    p.product_id,
    p.product_name,
    p.category,
    p.sub_category,
    ROUND(p.total_sales, 2) AS total_sales,
    ROUND(p.total_profit, 2) AS total_profit,
    ROUND(p.average_discount * 100, 2) AS average_discount_pct,
    ROUND(
        p.total_profit / NULLIF(p.total_sales, 0) * 100,
        2
    ) AS profit_margin_pct,
    ROUND(
        p.total_sales / NULLIF(o.all_product_sales, 0) * 100,
        2
    ) AS sales_contribution_pct
FROM product_performance p
CROSS JOIN overall_sales o
ORDER BY
    sales_contribution_pct DESC
LIMIT 20;