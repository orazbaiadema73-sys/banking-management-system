-- Кемінде 8 сүзу сұранысы

-- 1. Белсенді клиенттер
SELECT * FROM clients WHERE client_status = 'active';

-- 2. Алматы немесе Астана қаласындағы клиенттер
SELECT * FROM clients WHERE city = 'Almaty' OR city = 'Astana';

-- 3. Белсенді емес клиенттерді алып тастау
SELECT * FROM clients WHERE NOT client_status = 'inactive';

-- 4. Белгілі бір баланс аралығы
SELECT * FROM accounts WHERE balance BETWEEN 100000 AND 1000000;

-- 5. Таңдалған шот түрлері
SELECT * FROM accounts WHERE account_type_id IN (1,2);

-- 6. Email үлгісі
SELECT * FROM clients WHERE email LIKE 'client1%';

-- 7. Белгілі күндер арасындағы транзакциялар
SELECT * FROM transactions
WHERE transaction_date BETWEEN '2025-02-01' AND '2025-06-30';

-- 8. Аяқталған және сомасы үлкен транзакциялар
SELECT * FROM transactions
WHERE transaction_status = 'completed' AND amount > 100000;

-- 9. Кешіктірілген несие төлемдері
SELECT * FROM loan_payments WHERE payment_status = 'late';
