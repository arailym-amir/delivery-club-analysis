-- =====================================================================
-- Did the Delivery Club Deliver?  |  04 - Profit before vs after
-- Profit per line = sales_cost x profit_margin (from product_areas)
-- =====================================================================


-- Average profit per customer before and after the campaign,
-- for customers who joined (1) and did not join (0).
--
-- Result:
--   Not joined: $124.24 -> $125.37  (+$1.13)
--   Joined:     $237.51 -> $342.60  (+$105.09)
-- Each member also pays a $100 yearly fee.
-- Limitation: delivery costs are not in the data, so true profit is lower.

WITH customer_profit AS (
    SELECT
        t.customer_id,
        SUM(CASE WHEN t.transaction_date <  '2020-07-01'
                 THEN t.sales_cost * p.profit_margin ELSE 0 END) AS profit_before,
        SUM(CASE WHEN t.transaction_date >= '2020-07-01'
                 THEN t.sales_cost * p.profit_margin ELSE 0 END) AS profit_after
    FROM grocery_db.transactions t
    JOIN grocery_db.product_areas p
        ON t.product_area_id = p.product_area_id
    GROUP BY t.customer_id
)
SELECT
    c.signup_flag,
    COUNT(*)                                               AS customers,
    ROUND(AVG(COALESCE(cp.profit_before, 0))::numeric, 2) AS avg_profit_before,
    ROUND(AVG(COALESCE(cp.profit_after, 0))::numeric, 2)  AS avg_profit_after
FROM grocery_db.campaign_data c
LEFT JOIN customer_profit cp
    ON c.customer_id = cp.customer_id
GROUP BY c.signup_flag;
