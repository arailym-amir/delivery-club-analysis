-- =====================================================================
-- Did the Delivery Club Deliver?  |  06 - One row per customer
-- Combines every table into one clean dataset for Excel and Tableau.
-- Export the result as customer_level_data.csv
-- =====================================================================

WITH customer_money AS (
    SELECT
        t.customer_id,
        SUM(CASE WHEN t.transaction_date <  '2020-07-01' THEN t.sales_cost ELSE 0 END) AS sales_before,
        SUM(CASE WHEN t.transaction_date >= '2020-07-01' THEN t.sales_cost ELSE 0 END) AS sales_after,
        SUM(CASE WHEN t.transaction_date <  '2020-07-01'
                 THEN t.sales_cost * p.profit_margin ELSE 0 END)                       AS profit_before,
        SUM(CASE WHEN t.transaction_date >= '2020-07-01'
                 THEN t.sales_cost * p.profit_margin ELSE 0 END)                       AS profit_after
    FROM grocery_db.transactions t
    JOIN grocery_db.product_areas p
        ON t.product_area_id = p.product_area_id
    GROUP BY t.customer_id
)
SELECT
    c.customer_id,
    c.mailer_type,
    c.signup_flag,
    d.gender,
    d.credit_score,
    d.distance_from_store,
    CASE
        WHEN d.distance_from_store IS NULL THEN 'unknown'
        WHEN d.distance_from_store < 1    THEN '1. under 1 mile'
        WHEN d.distance_from_store < 2    THEN '2. 1-2 miles'
        WHEN d.distance_from_store < 3    THEN '3. 2-3 miles'
        ELSE '4. 3+ miles'
    END                                                    AS distance_band,
    l.customer_loyalty_score,
    ROUND(COALESCE(m.sales_before, 0)::numeric, 2)         AS sales_before,
    ROUND(COALESCE(m.sales_after, 0)::numeric, 2)          AS sales_after,
    ROUND(COALESCE(m.profit_before, 0)::numeric, 2)        AS profit_before,
    ROUND(COALESCE(m.profit_after, 0)::numeric, 2)         AS profit_after
FROM grocery_db.campaign_data c
LEFT JOIN grocery_db.customer_details d ON c.customer_id = d.customer_id
LEFT JOIN grocery_db.loyalty_scores   l ON c.customer_id = l.customer_id
LEFT JOIN customer_money              m ON c.customer_id = m.customer_id
ORDER BY c.customer_id;
