-- Daily account balance snapshot aggregation
-- Runs after DataStage load_accounts completes
INSERT INTO acct_balance_daily
SELECT
    a.account_id,
    a.customer_id,
    a.account_type,
    a.current_balance,
    a.available_balance,
    COALESCE(t.daily_credits, 0) AS daily_credits,
    COALESCE(t.daily_debits, 0) AS daily_debits,
    CURRENT_DATE AS snapshot_date
FROM accounts a
LEFT JOIN (
    SELECT
        account_id,
        SUM(CASE WHEN transaction_type = 'CREDIT' THEN transaction_amount ELSE 0 END) AS daily_credits,
        SUM(CASE WHEN transaction_type = 'DEBIT' THEN transaction_amount ELSE 0 END) AS daily_debits
    FROM transactions
    WHERE transaction_date = CURRENT_DATE - 1
      AND status = 'POSTED'
    GROUP BY account_id
) t ON a.account_id = t.account_id
WHERE a.account_status = 'ACTIVE';
