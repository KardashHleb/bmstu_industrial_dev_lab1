SELECT 
    a.account_id,
    c.full_name,
    COUNT(t.transaction_id) as operations_count,
    COALESCE(SUM(
        CASE 
            WHEN t.txn_type IN ('withdrawal', 'transfer_out', 'fee') 
            THEN t.amount 
        END
    ), 0) as total_debits
FROM accounts a
LEFT JOIN clients c ON a.client_id = c.client_id
LEFT JOIN transactions t ON a.account_id = t.account_id
GROUP BY a.account_id, c.full_name
ORDER BY a.account_id;