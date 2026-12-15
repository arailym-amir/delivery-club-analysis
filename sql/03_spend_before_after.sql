-- =====================================================================
-- Did the Delivery Club Deliver?  |  03 - Spending before vs after
-- Before = Apr 1 to Jun 30, 2020; After = Jul 1 to Sep 30, 2020
-- =====================================================================


-- Average sales per customer before and after the campaign,
-- for customers who joined (1) and did not join (0).
-- The CTE builds one row per customer; LEFT JOIN keeps customers
-- with no purchases, and COALESCE turns their empty values into 0.
--
-- Result:
--   Not joined (601): $645.96 -> $648.07   (+0.3%)
--   Joined     (269): $1,173.22 -> $1,696.75 (+44.6%)
-- Members were already bigger spenders (self-selection),
-- so the change is compared, not the level.

WITH customer_sales AS (
    SELECT
        customer_id,
        SUM(CASE WHEN transaction_date <  '2020-07-01' THEN sales_cost ELSE 0 END) AS sales_before,
        SUM(CASE WHEN transaction_date >= '2020-07-01' THEN sales_cost ELSE 0 END) AS sales_after
    FROM grocery_db.transactions
    GROUP BY customer_id
)
SELECT
    c.signup_flag,
    COUNT(*)                                             AS customers,
    ROUND(AVG(COALESCE(s.sales_before, 0))::numeric, 2) AS avg_sales_before,
    ROUND(AVG(COALESCE(s.sales_after, 0))::numeric, 2)  AS avg_sales_after
FROM grocery_db.campaign_data c
LEFT JOIN customer_sales s
    ON c.customer_id = s.customer_id
GROUP BY c.signup_flag;
