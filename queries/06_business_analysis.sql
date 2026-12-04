-- CASE 06 бизнес-аналитикасы

-- 1. Шоттар бойынша орташа баланс
SELECT ROUND(AVG(balance),2) AS average_account_balance
FROM accounts
WHERE account_status = 'active';

-- 2. Несие мерзімін/төлемін өткізіп алған клиенттер
SELECT DISTINCT cl.client_id, cl.first_name, cl.last_name, l.loan_id, lp.payment_date
FROM clients cl
JOIN loans l ON cl.client_id = l.client_id
JOIN loan_payments lp ON l.loan_id = lp.loan_id
WHERE lp.payment_status = 'late';

-- 3. Транзакциялардың жалпы көлемі
SELECT COUNT(*) AS transaction_count, SUM(amount) AS transaction_volume
FROM transactions
WHERE transaction_status = 'completed';

-- 4. Филиалдар бойынша белсенділік
SELECT b.branch_name, COUNT(t.transaction_id) AS operations_count,
       COALESCE(SUM(t.amount),0) AS total_amount
FROM branches b
LEFT JOIN transactions t ON b.branch_id = t.branch_id
GROUP BY b.branch_id, b.branch_name
ORDER BY operations_count DESC;

-- 5. Ең көп операция жасалған транзакция түрлері
SELECT tt.type_name, COUNT(*) AS operations_count, SUM(t.amount) AS total_amount
FROM transactions t
JOIN transaction_types tt ON t.transaction_type_id = tt.transaction_type_id
GROUP BY tt.type_name
ORDER BY operations_count DESC;

-- 6. Депозит түрлері бойынша салынған қаражат
SELECT dt.type_name, COUNT(d.deposit_id) AS deposits_count,
       SUM(d.principal_amount) AS total_principal
FROM deposit_types dt
LEFT JOIN deposits d ON dt.deposit_type_id = d.deposit_type_id
GROUP BY dt.type_name;

-- 7. Клиенттердің жалпы несие сомасы
SELECT cl.client_id, cl.first_name, cl.last_name, SUM(l.loan_amount) AS total_loans
FROM clients cl JOIN loans l ON cl.client_id = l.client_id
GROUP BY cl.client_id, cl.first_name, cl.last_name
ORDER BY total_loans DESC
LIMIT 10;

-- 8. Айлар бойынша транзакция динамикасы
SELECT DATE_TRUNC('month', transaction_date)::date AS month,
       COUNT(*) AS transaction_count, SUM(amount) AS total_amount
FROM transactions
GROUP BY DATE_TRUNC('month', transaction_date)
ORDER BY month;

-- 9. Белсенді карталар саны
SELECT card_type, COUNT(*) AS active_cards
FROM cards
WHERE card_status = 'active'
GROUP BY card_type;

-- 10. Комиссиялардан түскен сома
SELECT fee_type, SUM(fee_amount) AS total_fees
FROM fees
WHERE fee_status = 'charged'
GROUP BY fee_type;
