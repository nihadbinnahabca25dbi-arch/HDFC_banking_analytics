-- Reads:  products, customers
-- Makes:  v_holdings
-- Rule:   no loan rows; flag a start after the customer left
DROP VIEW IF EXISTS v_holdings;       -- safe to run twice
CREATE VIEW v_holdings AS             -- the rule, named
SELECT p.holding_id, p.customer_id,   -- the keys
  p.product, p.start_date,            -- what and when
  (c.is_churned = 1                   -- the customer left
   AND p.start_date > c.churn_date)   -- and this came later
    AS after_churn                    -- the new flag
FROM products p                       -- every holding
JOIN customers c                      -- and its holder
  ON c.customer_id = p.customer_id    -- on the key
WHERE p.product NOT IN ('Home Loan',  -- loans live in loans
  'Personal Loan', 'Auto Loan');      -- loans live in loans