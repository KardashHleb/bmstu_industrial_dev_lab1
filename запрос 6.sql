SELECT 
    c.full_name,
    SUM(t.amount) as total_operations
FROM clients c
JOIN accounts a ON c.client_id = a.client_id
JOIN transactions t ON a.account_id = t.account_id
WHERE EXTRACT(YEAR FROM t.txn_date) = 2024
GROUP BY c.client_id, c.full_name
ORDER BY total_operations DESC
LIMIT 5;