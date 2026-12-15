-- =====================================================================
-- Did the Delivery Club Deliver?  |  01 - Explore the data
-- Database: PostgreSQL, schema grocery_db (Data Science Infinity)
-- Author: Arailym Amir
-- =====================================================================


-- 1. First look at the campaign table
SELECT *
FROM grocery_db.campaign_data
LIMIT 10;


-- 2. Which mailer groups exist?
--    Result: Control, Mailer1, Mailer2
SELECT DISTINCT mailer_type
FROM grocery_db.campaign_data;


-- 3. How many customers are in each group?
--    COUNT(DISTINCT) confirms each customer appears only once.
--    Result: Control 159, Mailer1 375, Mailer2 336
SELECT
    mailer_type,
    COUNT(DISTINCT customer_id) AS customer_count
FROM grocery_db.campaign_data
GROUP BY mailer_type;


-- 4. Signups and signup rate per group
--    signup_flag is 1/0, so SUM = number of signups and AVG = signup rate.
--    Result: Mailer2 37.8%, Mailer1 32.8%, Control 11.9%
SELECT
    mailer_type,
    COUNT(DISTINCT customer_id) AS customer_count,
    SUM(signup_flag)            AS signups,
    ROUND(AVG(signup_flag), 3)  AS signup_rate
FROM grocery_db.campaign_data
GROUP BY mailer_type
ORDER BY signup_rate DESC;


-- 5. Date range of transactions, split around the July 1, 2020 campaign
--    Result: 2020-04-01 to 2020-09-30; 19,167 rows before vs 19,339 after
--    Note: the documentation says the campaign was in 2019, but the data
--    shows 2020-07-01, which matches the transaction dates. 2020 is used.
SELECT
    MIN(transaction_date) AS first_date,
    MAX(transaction_date) AS last_date,
    SUM(CASE WHEN transaction_date <  '2020-07-01' THEN 1 ELSE 0 END) AS rows_before,
    SUM(CASE WHEN transaction_date >= '2020-07-01' THEN 1 ELSE 0 END) AS rows_after
FROM grocery_db.transactions;
