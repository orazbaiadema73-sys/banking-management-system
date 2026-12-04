-- Additional indexes and integrity constraints
CREATE INDEX idx_clients_city ON clients(city);
CREATE INDEX idx_accounts_client ON accounts(client_id);
CREATE INDEX idx_transactions_date ON transactions(transaction_date);
CREATE INDEX idx_transactions_account ON transactions(account_id);
CREATE INDEX idx_loans_status ON loans(loan_status);
CREATE INDEX idx_loan_payments_date ON loan_payments(payment_date);

ALTER TABLE clients
    ADD CONSTRAINT chk_client_status
    CHECK (client_status IN ('active','inactive','blocked'));

ALTER TABLE accounts
    ADD CONSTRAINT chk_account_status
    CHECK (account_status IN ('active','blocked','closed'));

ALTER TABLE transactions
    ADD CONSTRAINT chk_transaction_status
    CHECK (transaction_status IN ('completed','pending','cancelled'));

ALTER TABLE loans
    ADD CONSTRAINT chk_loan_status
    CHECK (loan_status IN ('active','overdue','closed'));

ALTER TABLE deposits
    ADD CONSTRAINT chk_deposit_status
    CHECK (deposit_status IN ('active','closed'));
