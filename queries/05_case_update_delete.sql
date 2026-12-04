-- CASE логикасы: 4 мысал

-- 1. Шот балансын сегменттеу
SELECT account_number, balance,
CASE
    WHEN balance >= 1000000 THEN 'Premium'
    WHEN balance >= 300000 THEN 'Standard'
    ELSE 'Basic'
END AS balance_segment
FROM accounts;

-- 2. Клиент мәртебесін түсіндіру
SELECT client_id, first_name,
CASE WHEN client_status = 'active' THEN 'Белсенді' ELSE 'Белсенді емес' END AS status_label
FROM clients;

-- 3. Несие тәуекелі
SELECT loan_id, loan_amount, loan_status,
CASE WHEN loan_status = 'overdue' THEN 'High risk'
     WHEN loan_status = 'active' THEN 'Monitor'
     ELSE 'Closed' END AS risk_category
FROM loans;

-- 4. Төлем мәртебесі
SELECT payment_id, amount,
CASE WHEN payment_status = 'completed' THEN 'Successful'
     WHEN payment_status = 'pending' THEN 'Waiting'
     ELSE 'Other' END AS payment_label
FROM payments;

-- UPDATE мысалдары (оқу деректерінде ғана)
UPDATE clients SET client_status = 'active' WHERE client_id = 12;
UPDATE accounts SET balance = balance + 1000 WHERE account_id = 1;

-- DELETE мысалы: тек нақты бір демонстрациялық төлемді өшіру
-- Бұл сұранысты орындамас бұрын шартты тексеріңіз.
DELETE FROM payments WHERE payment_reference = 'PAY-00000250';

-- ALTER TABLE мысалдары
ALTER TABLE clients ADD COLUMN preferred_language VARCHAR(20) DEFAULT 'Kazakh';
ALTER TABLE branches ADD COLUMN support_email VARCHAR(120);

-- DROP мысалы: уақытша демонстрациялық кесте
CREATE TABLE demo_drop_table (id INT PRIMARY KEY, note TEXT);
DROP TABLE demo_drop_table;
