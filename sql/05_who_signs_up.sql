-- =====================================================================
-- Did the Delivery Club Deliver?  |  05 - Who signs up?
-- =====================================================================


-- 1. Customer profile: members vs non-members
--    Result:
--      Not joined: avg distance 1.39 mi, credit 0.59, 41% female
--      Joined:     avg distance 5.37 mi, credit 0.61, 90% female
--    Note: the average distance for members is pulled up by outliers
--    (401, 114 and 44 miles). Medians: 3.38 mi (members) vs 1.10 mi.
--    5 customers are missing distance, 5 gender, 8 credit score.
SELECT
    c.signup_flag,
    COUNT(*)                                                    AS customers,
    ROUND(AVG(d.distance_from_store)::numeric, 2)               AS avg_distance_miles,
    ROUND(AVG(d.credit_score)::numeric, 2)                      AS avg_credit_score,
    ROUND(AVG(CASE WHEN d.gender = 'F' THEN 1.0 ELSE 0 END), 3) AS share_female
FROM grocery_db.campaign_data c
LEFT JOIN grocery_db.customer_details d
    ON c.customer_id = d.customer_id
GROUP BY c.signup_flag;


-- 2. Signup rate by distance band (bands are not affected by outliers)
--    Result:
--      under 1 mile:  292 customers,  4.8%
--      1-2 miles:     201 customers, 17.9%
--      2-3 miles:     158 customers, 36.7%
--      3+ miles:      214 customers, 73.8%
--      unknown:         5 customers (too few to use)
SELECT
    CASE
        WHEN d.distance_from_store IS NULL THEN 'unknown'
        WHEN d.distance_from_store < 1    THEN '1. under 1 mile'
        WHEN d.distance_from_store < 2    THEN '2. 1-2 miles'
        WHEN d.distance_from_store < 3    THEN '3. 2-3 miles'
        ELSE '4. 3+ miles'
    END                          AS distance_band,
    COUNT(*)                     AS customers,
    SUM(c.signup_flag)           AS signups,
    ROUND(AVG(c.signup_flag), 3) AS signup_rate
FROM grocery_db.campaign_data c
LEFT JOIN grocery_db.customer_details d
    ON c.customer_id = d.customer_id
GROUP BY distance_band
ORDER BY distance_band;
