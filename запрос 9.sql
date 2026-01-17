SELECT 
    c.full_name as client_name,
    cr.card_id,
    a.account_id,
    cr.card_type,
    cr.issued_at,
    cr.expires_at,
    cr.status
FROM cards cr
JOIN accounts a ON cr.account_id = a.account_id
JOIN clients c ON a.client_id = c.client_id
WHERE cr.status = 'active'
    AND cr.expires_at > CURRENT_DATE
ORDER BY c.full_name, cr.expires_at;