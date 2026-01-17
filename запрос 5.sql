WITH incoming_totals AS (
    SELECT 
        account_id,
        SUM(amount) as total_incoming
    FROM transactions
    WHERE txn_type IN ('deposit', 'transfer_in')
    GROUP BY account_id
),
bank_avg AS (
    SELECT AVG(total_incoming) as avg_incoming
    FROM incoming_totals
)
SELECT 
    a.account_id,
    c.full_name,
    it.total_incoming,
    ba.avg_incoming
FROM accounts a
JOIN clients c ON a.client_id = c.client_id
JOIN incoming_totals it ON a.account_id = it.account_id
CROSS JOIN bank_avg ba
WHERE it.total_incoming > ba.avg_incoming
ORDER BY it.total_incoming DESC;