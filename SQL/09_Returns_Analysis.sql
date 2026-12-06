USE retail_sales_profitability;

-- A1. Inspect the returns table.
SELECT
    COUNT(*) AS return_record_count,
    COUNT(DISTINCT order_id) AS distinct_returned_order_ids,
    SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END)
        AS null_order_id_count
FROM returns;

-- A2. Inspect the recorded return statuses.
SELECT
    returned,
    COUNT(*) AS record_count
FROM returns
GROUP BY returned
ORDER BY returned;

-- A3. Check whether an order appears more than once
-- in the returns table.
SELECT
    order_id,
    COUNT(*) AS occurrence_count
FROM returns
GROUP BY order_id
HAVING COUNT(*) > 1
ORDER BY occurrence_count DESC, order_id;

  -- B — Calculate the overall return rate.
-- Count each returned order once, even when it has multiple order lines.

WITH returned_orders AS (
    SELECT DISTINCT order_id
    FROM returns
    WHERE order_id IS NOT NULL
),
order_summary AS (
    SELECT COUNT(DISTINCT order_id) AS total_orders
    FROM orders_final
    WHERE order_id IS NOT NULL
)
SELECT
    o.total_orders,
    COUNT(r.order_id) AS returned_orders,
    o.total_orders - COUNT(r.order_id) AS non_returned_orders,
    ROUND(
        COUNT(r.order_id) * 100.0 / NULLIF(o.total_orders, 0),
        2
    ) AS return_rate_pct
FROM order_summary AS o
LEFT JOIN returned_orders AS r
    ON r.order_id IN (
        SELECT DISTINCT order_id
        FROM orders_final
        WHERE order_id IS NOT NULL
    )
GROUP BY o.total_orders;

 -- C — Validate return IDs against the orders table
 
 SELECT
    COUNT(DISTINCT r.order_id) AS unmatched_returned_orders
FROM (
    SELECT DISTINCT order_id
    FROM returns
    WHERE order_id IS NOT NULL
) r
LEFT JOIN (
    SELECT DISTINCT order_id
    FROM orders_final
    WHERE order_id IS NOT NULL
) o
    ON r.order_id = o.order_id
WHERE o.order_id IS NULL;

-- List the unmatched IDs, if any.

 -- D — Analyse return rates by region
 
 WITH returned_orders AS (
    SELECT DISTINCT order_id
    FROM returns
    WHERE order_id IS NOT NULL
),
order_region AS (
    SELECT
        order_id,
        region
    FROM orders_final
    WHERE order_id IS NOT NULL
    GROUP BY order_id, region
)
SELECT
    o.region,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT r.order_id) AS returned_orders,
    ROUND(
        COUNT(DISTINCT r.order_id)
        / NULLIF(COUNT(DISTINCT o.order_id), 0) * 100,
        2
    ) AS return_rate_pct
FROM order_region o
LEFT JOIN returned_orders r
    ON o.order_id = r.order_id
GROUP BY o.region
ORDER BY return_rate_pct DESC;

  -- E — Analyse return rates by category and sub-category
  
  WITH returned_orders AS (
    SELECT DISTINCT order_id
    FROM returns
    WHERE order_id IS NOT NULL
)
SELECT
    o.category,
    o.sub_category,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT r.order_id) AS returned_orders,
    ROUND(
        COUNT(DISTINCT r.order_id)
        / NULLIF(COUNT(DISTINCT o.order_id), 0) * 100,
        2
    ) AS return_rate_pct,
    ROUND(SUM(o.sales), 2) AS associated_order_line_sales,
    ROUND(SUM(o.profit), 2) AS associated_order_line_profit
FROM orders_final o
LEFT JOIN returned_orders r
    ON o.order_id = r.order_id
GROUP BY
    o.category,
    o.sub_category
ORDER BY
    return_rate_pct DESC,
    returned_orders DESC;
    
    -- F — Compare recorded sale
    WITH returned_orders AS (
    SELECT DISTINCT order_id
    FROM returns
    WHERE order_id IS NOT NULL
),
order_lines_with_status AS (
    SELECT
        o.order_id,
        o.sales,
        o.profit,
        o.quantity,
        CASE
            WHEN r.order_id IS NOT NULL THEN 'Returned'
            ELSE 'Not listed as returned'
        END AS return_status
    FROM orders_final o
    LEFT JOIN returned_orders r
        ON o.order_id = r.order_id
)
SELECT
    return_status,
    COUNT(*) AS order_line_count,
    COUNT(DISTINCT order_id) AS distinct_orders,
    ROUND(SUM(sales), 2) AS recorded_sales,
    ROUND(SUM(profit), 2) AS recorded_profit,
    SUM(quantity) AS recorded_quantity,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS recorded_profit_margin_pct
FROM order_lines_with_status
GROUP BY return_status
ORDER BY return_status;

 -- G — Identify products associated with returned orders
 
 WITH returned_orders AS (
    SELECT DISTINCT order_id
    FROM returns
    WHERE order_id IS NOT NULL
)
SELECT
    o.product_id,
    o.product_name,
    o.category,
    o.sub_category,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT r.order_id) AS returned_orders,
    ROUND(
        COUNT(DISTINCT r.order_id)
        / NULLIF(COUNT(DISTINCT o.order_id), 0) * 100,
        2
    ) AS return_rate_pct,
    ROUND(SUM(o.sales), 2) AS recorded_sales,
    ROUND(SUM(o.profit), 2) AS recorded_profit
FROM orders_final o
LEFT JOIN returned_orders r
    ON o.order_id = r.order_id
GROUP BY
    o.product_id,
    o.product_name,
    o.category,
    o.sub_category
HAVING COUNT(DISTINCT r.order_id) > 0
ORDER BY
    return_rate_pct DESC,
    returned_orders DESC;
    
    
SELECT DISTINCT
    r.order_id
FROM returns r
LEFT JOIN (
    SELECT DISTINCT order_id
    FROM orders_final
    WHERE order_id IS NOT NULL
) o
    ON r.order_id = o.order_id
WHERE r.order_id IS NOT NULL
  AND o.order_id IS NULL
ORDER BY r.order_id;



  -- H — Analyse return patterns over time
  
  WITH returned_orders AS (
    SELECT DISTINCT order_id
    FROM returns
    WHERE order_id IS NOT NULL
),
order_month AS (
    SELECT
        o.order_id,
        YEAR(MIN(o.order_date)) AS order_year,
        MONTH(MIN(o.order_date)) AS order_month
    FROM orders_final o
    GROUP BY o.order_id
)
SELECT
    om.order_year,
    om.order_month,
    COUNT(DISTINCT om.order_id) AS total_orders,
    COUNT(DISTINCT r.order_id) AS returned_orders,
    ROUND(
        COUNT(DISTINCT r.order_id)
        / NULLIF(COUNT(DISTINCT om.order_id), 0) * 100,
        2
    ) AS return_rate_pct
FROM order_month om
LEFT JOIN returned_orders r
    ON om.order_id = r.order_id
GROUP BY
    om.order_year,
    om.order_month
ORDER BY
    om.order_year,
    om.order_month;
    
    -- I — Analyse customers associated with returned orders
    
    WITH returned_orders AS (
    SELECT DISTINCT order_id
    FROM returns
    WHERE order_id IS NOT NULL
)
SELECT
    o.customer_id,
    o.customer_name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT r.order_id) AS returned_orders,
    ROUND(
        COUNT(DISTINCT r.order_id)
        / NULLIF(COUNT(DISTINCT o.order_id), 0) * 100,
        2
    ) AS return_rate_pct,
    ROUND(SUM(o.sales), 2) AS recorded_sales,
    ROUND(SUM(o.profit), 2) AS recorded_profit
FROM orders_final o
LEFT JOIN returned_orders r
    ON o.order_id = r.order_id
GROUP BY
    o.customer_id,
    o.customer_name
HAVING COUNT(DISTINCT r.order_id) > 0
ORDER BY
    returned_orders DESC,
    return_rate_pct DESC;
  
