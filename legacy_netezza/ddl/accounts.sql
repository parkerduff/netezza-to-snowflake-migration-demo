-- ============================================================
-- Legacy Netezza DDL: ACCOUNTS
-- Source System: Core Banking Platform
-- Load Frequency: Daily (T+1)
-- Owner: Enterprise Data Architecture
-- ============================================================

CREATE TABLE accounts
(
  account_id          INTEGER         NOT NULL,
  customer_id         INTEGER         NOT NULL,
  account_number      VARCHAR(20)     NOT NULL,
  account_type        VARCHAR(30),        -- CHECKING, SAVINGS, CD, MONEY_MARKET, LOC
  product_code        VARCHAR(10),        -- Internal product classification
  branch_id           INTEGER,
  branch_name         VARCHAR(100),
  open_date           DATE,
  close_date          DATE,
  account_status      VARCHAR(10),        -- ACTIVE, CLOSED, DORMANT, FROZEN
  current_balance     NUMERIC(15,2),
  available_balance   NUMERIC(15,2),
  interest_rate       NUMERIC(7,4),
  overdraft_limit     NUMERIC(12,2),
  last_activity_date  DATE,
  risk_rating         VARCHAR(5),         -- 1-5 scale, regulatory requirement
  officer_id          INTEGER,            -- Relationship manager
  cost_center         VARCHAR(10),
  gl_account_code     VARCHAR(15),        -- General ledger mapping
  source_system       VARCHAR(30)     DEFAULT 'CORE_BANKING',
  load_timestamp      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP,
  batch_id            INTEGER
)
DISTRIBUTE ON (account_id);

-- Netezza zone maps will auto-optimize on account_id and branch_id
-- Estimated row count: ~2M active accounts

COMMENT ON TABLE accounts IS 'Master account table sourced from core banking via DataStage nightly batch. Includes all retail and commercial deposit accounts. Used downstream by regulatory reporting, customer analytics, and branch performance dashboards.';
