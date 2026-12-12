-- Fixes:  tab 3 defect 3 (loans)
-- Reads:  loans, customers
-- Makes:  v_loans-- Rule:   flag a loan paid out after the customer's churn_date
DROP VIEW IF EXISTS v_loans;             -- safe to run twice
CREATE VIEW v_loans AS                   -- the rule, named
SELECT l.*,                              -- every column as it was
  (c.is_churned = 1                      -- the customer left
   AND l.disbursal_date > c.churn_date)  -- and this came later
    AS after_churn                       -- the new flag
FROM loans l                             -- every loan
JOIN customers c                         -- and its borrower
  ON c.customer_id = l.customer_id;      -- on the key