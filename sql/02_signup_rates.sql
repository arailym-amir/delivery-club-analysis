-- =====================================================================
-- Did the Delivery Club Deliver?  |  02 - Counts for the chi-square tests
-- The chi-square tests themselves are in 02_chi_square_test.py
-- =====================================================================


-- 1. Mailer 1 vs Mailer 2: signed up vs did not sign up
--    Result: Mailer1 123 / 252, Mailer2 127 / 209
--    Chi-square: 1.94, p = 0.164 -> no significant difference
SELECT
    mailer_type,
    SUM(signup_flag)            AS signed_up,
    COUNT(*) - SUM(signup_flag) AS did_not_sign_up
FROM grocery_db.campaign_data
WHERE mailer_type IN ('Mailer1', 'Mailer2')
GROUP BY mailer_type
ORDER BY mailer_type;


-- 2. Any mailer vs Control: signed up vs did not sign up
--    Result: Mailers 250 / 461, Control 19 / 140
--    Chi-square: 32.78, p < 0.001 -> mailers clearly increased signups
SELECT
    CASE WHEN mailer_type = 'Control' THEN 'Control' ELSE 'Mailer' END AS group_type,
    SUM(signup_flag)            AS signed_up,
    COUNT(*) - SUM(signup_flag) AS did_not_sign_up
FROM grocery_db.campaign_data
GROUP BY group_type
ORDER BY group_type DESC;
