-- Fixes:  tab 3 defect 2-- Reads:  customers, accounts
-- Makes:  v_customers
-- Rule:   total_balance_inr is the sum over all accounts of a customer
DROP VIEW IF EXISTS v_customers;             -- safe to run twice
CREATE VIEW v_customers AS                   -- the rule, named
SELECT c.customer_id, c.join_date, c.city,   -- who they are
  c.state, c.age_band, c.gender,             -- who they are
  c.segment, c.income_band,                  -- the groups
  c.num_products, c.ab_group,                -- the label for Step 4
  c.is_churned, c.churn_date,                -- the outcome
  COALESCE(a.n, 0) AS n_accounts,            -- no account = 0
  COALESCE(a.total, 0) AS total_balance_inr  -- no balance = 0
FROM customers c                             -- every customer
LEFT JOIN (SELECT customer_id,               -- roll up FIRST
    COUNT(*) AS n,                           -- accounts held
    SUM(balance_inr) AS total                -- rupees held
  FROM accounts GROUP BY customer_id) a      -- one row per customer
  ON a.customer_id = c.customer_id;          -- one to one