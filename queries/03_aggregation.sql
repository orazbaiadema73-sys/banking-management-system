-- Агрегаттау және GROUP BY / HAVING

-- 1. Клиенттер саны
SELECT COUNT(*) AS total_clients FROM clients;

-- 2. Шоттардағы жалпы баланс
SELECT SUM(balance) AS total_balance FROM accounts;

-- 3. Орташа шот балансы
SELECT AVG(balance) AS average_balance FROM accounts;

-- 4. Ең төменгі және ең жоғары баланс
SELECT MIN(balance) AS min_balance, MAX(balance) AS max_balance FROM accounts;

-- 5. Қала бойынша клиенттер саны
SELECT city, COUNT(*) AS clients_count
FROM clients
GROUP BY city;

-- 6. Валюта бойынша орташа баланс
SELECT c.currency_code, AVG(a.balance) AS avg_balance
FROM accounts a JOIN currencies c ON a.currency_id = c.currency_id
GROUP BY c.currency_code;

-- 7. Орташа балансы 500 000-нан жоғары филиалдар
SELECT b.branch_name, AVG(a.balance) AS avg_balance
FROM accounts a JOIN branches b ON a.branch_id = b.branch_id
GROUP BY b.branch_name
HAVING AVG(a.balance) > 500000;

-- 8. Клиенттері 20-дан көп қалалар
SELECT city, COUNT(*) AS clients_count
FROM clients
GROUP BY city
HAVING COUNT(*) > 20;

-- 9. Транзакция саны 30-дан асатын операция түрлері
SELECT tt.type_name, COUNT(*) AS transaction_count
FROM transactions t JOIN transaction_types tt ON t.transaction_type_id = tt.transaction_type_id
GROUP BY tt.type_name
HAVING COUNT(*) > 30;

-- 10. WHERE + GROUP BY + HAVING
SELECT account_id, SUM(amount) AS total_spent
FROM transactions
WHERE transaction_status = 'completed'
GROUP BY account_id
HAVING SUM(amount) > 200000;
