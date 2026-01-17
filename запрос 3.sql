SELECT 
    c.full_name,
    COUNT(a.account_id) as account_count
FROM clients c
LEFT JOIN accounts a ON c.client_id = a.client_id
GROUP BY c.client_id, c.full_name
ORDER BY account_count DESC, c.full_name;