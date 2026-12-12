-- File:   sql/08_indexes.sql
-- Makes:  indexes on the key columns that had none
CREATE INDEX IF NOT EXISTS ix_a_id    -- safe to run twice
  ON accounts(account_id);            -- the account key
CREATE INDEX IF NOT EXISTS ix_c_id    -- safe to run twice
  ON customers(customer_id);          -- the customer key
CREATE INDEX IF NOT EXISTS ix_f_id    -- safe to run twice
  ON customer_features(customer_id);  -- the feature key