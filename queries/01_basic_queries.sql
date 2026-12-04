-- 1. Барлық клиенттер
SELECT * FROM clients;

-- 2. Қайталанбайтын қалалар
SELECT DISTINCT city FROM clients;

-- 3. Белсенді шоттар
SELECT account_id, account_number, balance
FROM accounts
WHERE account_status = 'active';

-- 4. Клиенттерді тіркелу күні бойынша сұрыптау
SELECT client_id, first_name, last_name, registration_date
FROM clients
ORDER BY registration_date DESC;

-- 5. Ең жоғары балансы бар алғашқы 10 шот
SELECT account_number, balance
FROM accounts
ORDER BY balance DESC
LIMIT 10;
