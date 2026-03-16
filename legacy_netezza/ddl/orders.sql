CREATE TABLE transactions
(
  transaction_id      INTEGER         NOT NULL,
  account_id          INTEGER         NOT NULL,
  customer_id         INTEGER         NOT NULL,
  transaction_type    VARCHAR(10),        -- CREDIT, DEBIT
  transaction_amount  NUMERIC(15,2),
  transaction_date    DATE,
  channel             VARCHAR(20),        -- BRANCH, ACH, WIRE, ATM, ONLINE, MOBILE, POS
  status              VARCHAR(20),        -- POSTED, DECLINED, PENDING
  description         VARCHAR(200)
)
DISTRIBUTE ON (account_id);
