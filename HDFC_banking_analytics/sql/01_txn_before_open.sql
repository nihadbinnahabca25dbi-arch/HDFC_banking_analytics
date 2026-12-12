-- File:   sql/01_txn_before_open.sql-- Fixes:  tab 3 defect 1-- Reads:  transactions, accounts-- Makes:  v_txn_open-- Rule:   flag a transaction dated before its account opened
DROP VIEW IF EXISTS v_txn_open;    -- safe to run twice
CREATE VIEW v_txn_open AS          -- the rule, named
SELECT t.*,                        -- every column as it was
  (t.txn_date < a.open_date)       -- 1 if before the account
    AS before_open                 -- the new flag
FROM transactions t                -- every transaction
JOIN accounts a                    -- and its account
  ON a.account_id = t.account_id;  -- on the key