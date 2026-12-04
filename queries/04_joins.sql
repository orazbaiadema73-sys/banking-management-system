-- Кемінде 8 JOIN мысалы

-- 1. Клиент және оның шоттары
SELECT cl.first_name, cl.last_name, a.account_number, a.balance
FROM clients cl INNER JOIN accounts a ON cl.client_id = a.client_id;

-- 2. Шот және филиал
SELECT a.account_number, b.branch_name, b.city
FROM accounts a INNER JOIN branches b ON a.branch_id = b.branch_id;

-- 3. Шот және валюта
SELECT a.account_number, c.currency_code, a.balance
FROM accounts a INNER JOIN currencies c ON a.currency_id = c.currency_id;

-- 4. Клиент, шот және шот түрі
SELECT cl.first_name, cl.last_name, a.account_number, at.type_name
FROM clients cl
JOIN accounts a ON cl.client_id = a.client_id
JOIN account_types at ON a.account_type_id = at.account_type_id;

-- 5. Транзакция, клиент, операция түрі және филиал (4 кесте)
SELECT t.transaction_id, cl.first_name, tt.type_name, b.branch_name, t.amount
FROM transactions t
JOIN accounts a ON t.account_id = a.account_id
JOIN clients cl ON a.client_id = cl.client_id
JOIN transaction_types tt ON t.transaction_type_id = tt.transaction_type_id
LEFT JOIN branches b ON t.branch_id = b.branch_id;

-- 6. Клиенттер және несиелері
SELECT cl.first_name, cl.last_name, l.loan_amount, l.loan_status
FROM clients cl LEFT JOIN loans l ON cl.client_id = l.client_id;

-- 7. Несие және төлемдер
SELECT l.loan_id, l.loan_amount, lp.payment_date, lp.amount, lp.payment_status
FROM loans l LEFT JOIN loan_payments lp ON l.loan_id = lp.loan_id;

-- 8. Депозит, клиент және депозит түрі
SELECT cl.first_name, d.principal_amount, dt.type_name, dt.annual_rate
FROM deposits d
JOIN clients cl ON d.client_id = cl.client_id
JOIN deposit_types dt ON d.deposit_type_id = dt.deposit_type_id;

-- 9. RIGHT JOIN мысалы
SELECT cl.client_id, cl.first_name, a.account_number
FROM accounts a RIGHT JOIN clients cl ON a.client_id = cl.client_id;

-- 10. FULL OUTER JOIN (PostgreSQL қолдайды)
SELECT a.account_id, t.transaction_id
FROM accounts a FULL OUTER JOIN transactions t ON a.account_id = t.account_id;
