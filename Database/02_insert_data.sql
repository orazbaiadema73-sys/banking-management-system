-- Synthetic demo data for CASE 06. Run after 01_create_tables.sql.
INSERT INTO branches (branch_name, city, address, phone, opened_date) VALUES
('Central Branch','Almaty','Dostyk Ave 10','+77270000001','2015-01-10'),
('Astana Branch','Astana','Mangilik El 20','+77170000002','2016-03-15'),
('Shymkent Branch','Shymkent','Tauke Khan 15','+77250000003','2017-06-20'),
('Karaganda Branch','Karaganda','Bukhar Zhyrau 30','+77210000004','2018-09-01'),
('Aktobe Branch','Aktobe','Abulkhair Khan 12','+77130000005','2019-02-12');

INSERT INTO currencies (currency_code,currency_name,exchange_rate) VALUES
('KZT','Kazakhstani Tenge',1),
('USD','US Dollar',495.0000),
('EUR','Euro',535.0000),
('RUB','Russian Ruble',5.2000),
('GBP','British Pound',625.0000);

INSERT INTO account_types (type_name,description,minimum_balance,monthly_fee) VALUES
('Current','Күнделікті операцияларға арналған шот',0,0),
('Savings','Жинақ шоты',10000,0),
('Salary','Жалақы шоты',0,0),
('Business','Бизнес шоты',50000,1500);

INSERT INTO transaction_types (type_name,direction,description) VALUES
('Deposit','income','Шотқа ақша салу'),
('Withdrawal','expense','Қолма-қол ақша алу'),
('Transfer In','income','Кіріс аударым'),
('Transfer Out','expense','Шығыс аударым'),
('Card Purchase','expense','Картамен сатып алу'),
('Loan Disbursement','income','Несие қаражатын беру'),
('Loan Repayment','expense','Несие төлемі'),
('Interest','income','Пайыз есептеу');

INSERT INTO deposit_types (type_name,annual_rate,minimum_term_months) VALUES
('Standard',10.50,6),
('Flexible',8.00,3),
('Premium',13.00,12);

-- 100 clients
INSERT INTO clients (first_name,last_name,email,phone,birth_date,registration_date,city,client_status)
SELECT
    (ARRAY['Ayan','Dana','Arman','Aruzhan','Dias','Madina','Nurlan','Aliya','Miras','Amina'])[((g-1)%10)+1],
    (ARRAY['Akhmetov','Saparova','Omarov','Kassymova','Bekov','Tulegenova','Nazarov','Iskakova','Serik','Zhaksylyk'])[((g-1)%10)+1],
    'client'||g||'@example.kz',
    '+7701'||LPAD(g::text,7,'0'),
    DATE '1980-01-01' + ((g*97)%12000),
    DATE '2023-01-01' + ((g*11)%1000),
    (ARRAY['Almaty','Astana','Shymkent','Karaganda','Aktobe'])[((g-1)%5)+1],
    CASE WHEN g%12=0 THEN 'inactive' ELSE 'active' END
FROM generate_series(1,100) AS g;

-- 150 accounts
INSERT INTO accounts (client_id,branch_id,account_type_id,currency_id,account_number,balance,opened_at,account_status)
SELECT
    ((g-1)%100)+1,
    ((g-1)%5)+1,
    ((g-1)%4)+1,
    ((g-1)%5)+1,
    'KZ'||LPAD(g::text,20,'0'),
    (50000 + (g*13791)%2500000)::NUMERIC(14,2),
    DATE '2023-01-01' + ((g*7)%1000),
    CASE WHEN g%25=0 THEN 'blocked' ELSE 'active' END
FROM generate_series(1,150) AS g;

-- 100 cards
INSERT INTO cards (account_id,card_last4,card_type,issued_at,expires_at,card_status)
SELECT g, LPAD((1000+g)::text,4,'0'),
       CASE WHEN g%2=0 THEN 'Visa' ELSE 'Mastercard' END,
       DATE '2024-01-01' + (g%300),
       DATE '2028-01-01' + (g%300),
       CASE WHEN g%20=0 THEN 'blocked' ELSE 'active' END
FROM generate_series(1,100) AS g;

-- 400 transactions
INSERT INTO transactions (account_id,transaction_type_id,branch_id,currency_id,amount,transaction_date,transaction_status,description)
SELECT
    ((g-1)%150)+1,
    ((g-1)%8)+1,
    ((g-1)%5)+1,
    ((g-1)%5)+1,
    (1000 + (g*7919)%500000)::NUMERIC(14,2),
    TIMESTAMP '2025-01-01 09:00:00' + (g * INTERVAL '19 hours'),
    CASE WHEN g%17=0 THEN 'pending' WHEN g%29=0 THEN 'cancelled' ELSE 'completed' END,
    'Demo transaction #'||g
FROM generate_series(1,400) AS g;

-- 100 transfers
INSERT INTO transfers (from_account_id,to_account_id,transaction_id,amount,transfer_date,transfer_status)
SELECT
    ((g-1)%150)+1,
    ((g+49)%150)+1,
    g,
    (5000 + (g*1237)%200000)::NUMERIC(14,2),
    TIMESTAMP '2025-02-01 10:00:00' + (g * INTERVAL '2 days'),
    CASE WHEN g%13=0 THEN 'pending' ELSE 'completed' END
FROM generate_series(1,100) AS g;

-- 40 loans
INSERT INTO loans (client_id,account_id,loan_amount,interest_rate,issue_date,due_date,loan_status)
SELECT
    g,
    g,
    (300000 + g*25000)::NUMERIC(14,2),
    (8 + (g%9)*0.5)::NUMERIC(5,2),
    DATE '2024-01-01' + (g*5),
    DATE '2027-01-01' + (g*5),
    CASE WHEN g%9=0 THEN 'overdue' WHEN g%7=0 THEN 'closed' ELSE 'active' END
FROM generate_series(1,40) AS g;

-- 200 loan payments
INSERT INTO loan_payments (loan_id,payment_date,amount,payment_status,payment_method)
SELECT
    ((g-1)%40)+1,
    DATE '2025-01-15' + (g*3),
    (15000 + (g*317)%80000)::NUMERIC(14,2),
    CASE WHEN g%19=0 THEN 'late' WHEN g%23=0 THEN 'pending' ELSE 'paid' END,
    CASE WHEN g%2=0 THEN 'card' ELSE 'bank_transfer' END
FROM generate_series(1,200) AS g;

-- 50 deposits
INSERT INTO deposits (client_id,account_id,deposit_type_id,principal_amount,opened_at,maturity_date,deposit_status)
SELECT
    g,
    g,
    ((g-1)%3)+1,
    (100000 + g*50000)::NUMERIC(14,2),
    DATE '2025-01-01' + g,
    DATE '2026-06-01' + g,
    CASE WHEN g%10=0 THEN 'closed' ELSE 'active' END
FROM generate_series(1,50) AS g;

-- 80 fees
INSERT INTO fees (account_id,transaction_id,fee_type,fee_amount,charged_at,fee_status)
SELECT
    ((g-1)%150)+1,
    g,
    CASE WHEN g%2=0 THEN 'Transfer fee' ELSE 'Service fee' END,
    (100 + (g%15)*50)::NUMERIC(10,2),
    TIMESTAMP '2025-03-01 12:00:00' + (g*INTERVAL '1 day'),
    CASE WHEN g%11=0 THEN 'waived' ELSE 'charged' END
FROM generate_series(1,80) AS g;

-- 250 payments
INSERT INTO payments (account_id,transaction_id,payment_reference,payment_category,amount,payment_date,payment_status)
SELECT
    ((g-1)%150)+1,
    ((g-1)%250)+1,
    'PAY-'||LPAD(g::text,8,'0'),
    CASE WHEN g%3=0 THEN 'utility' WHEN g%3=1 THEN 'loan' ELSE 'purchase' END,
    (2000 + (g*997)%150000)::NUMERIC(14,2),
    TIMESTAMP '2025-04-01 08:00:00' + (g*INTERVAL '12 hours'),
    CASE WHEN g%21=0 THEN 'pending' ELSE 'completed' END
FROM generate_series(1,250) AS g;
