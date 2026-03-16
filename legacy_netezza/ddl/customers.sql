CREATE TABLE customers
(
  customer_id     INTEGER         NOT NULL,
  first_name      VARCHAR(100),
  last_name       VARCHAR(100),
  customer_type   VARCHAR(20),        -- RETAIL, COMMERCIAL
  risk_rating     VARCHAR(10),        -- LOW, MEDIUM, HIGH
  branch_id       INTEGER,
  kyc_status      VARCHAR(20),        -- VERIFIED, PENDING
  created_at      TIMESTAMP
)
DISTRIBUTE ON (customer_id);
