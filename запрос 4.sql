SELECT 
    c.full_name,
    COUNT(a.account_id) as active_accounts
FROM clients c
JOIN accounts a ON c.client_id = a.client_id
WHERE a.status = 'active'
GROUP BY c.client_id, c.full_name
HAVING COUNT(a.account_id) >= 2
ORDER BY active_accounts DESC, c.full_name;