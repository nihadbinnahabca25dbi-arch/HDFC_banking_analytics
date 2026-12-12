-- File:   sql/06_accounts.sql
-- Fixes:  tab 3 defects 3 and 6 (accounts)
-- Reads:  accounts, customers
-- Makes:  v_accounts-- Rule:   no status column; flag an account opened after churn
DROP VIEW IF EXISTS v_accounts;      -- safe to run twice
CREATE VIEW v_accounts AS            -- the rule, named
SELECT a.account_id, a.customer_id,  -- the keys
  a.account_type, a.open_date,       -- type and date
  a.balance_inr, a.branch_city,      -- balance and branch
  (c.is_churned = 1                  -- the customer left
   AND a.open_date > c.churn_date)   -- and this came later
    AS after_churn                   -- the new flag
FROM accounts a                      -- every account
JOIN customers c                     -- and its owner
  ON c.customer_id = a.customer_id;  -- on the key