-- CASE 06: BANKING MANAGEMENT SYSTEM
-- PostgreSQL DDL. Алдымен banking_management деректер қорын pgAdmin-де ашыңыз.

CREATE TABLE branches (
    branch_id SERIAL PRIMARY KEY,
    branch_name VARCHAR(100) NOT NULL,
    city VARCHAR(80) NOT NULL,
    address VARCHAR(200) NOT NULL,
    phone VARCHAR(20) UNIQUE,
    opened_date DATE NOT NULL
);

CREATE TABLE clients (
    client_id SERIAL PRIMARY KEY,
    first_name VARCHAR(60) NOT NULL,
    last_name VARCHAR(60) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL UNIQUE,
    birth_date DATE NOT NULL,
    registration_date DATE NOT NULL DEFAULT CURRENT_DATE,
    city VARCHAR(80) NOT NULL,
    client_status VARCHAR(20) NOT NULL DEFAULT 'active'
);

CREATE TABLE currencies (
    currency_id SERIAL PRIMARY KEY,
    currency_code CHAR(3) NOT NULL UNIQUE,
    currency_name VARCHAR(50) NOT NULL,
    exchange_rate NUMERIC(12,4) NOT NULL CHECK (exchange_rate > 0)
);

CREATE TABLE account_types (
    account_type_id SERIAL PRIMARY KEY,
    type_name VARCHAR(50) NOT NULL UNIQUE,
    description VARCHAR(200),
    minimum_balance NUMERIC(14,2) NOT NULL DEFAULT 0 CHECK (minimum_balance >= 0),
    monthly_fee NUMERIC(10,2) NOT NULL DEFAULT 0 CHECK (monthly_fee >= 0)
);

CREATE TABLE accounts (
    account_id SERIAL PRIMARY KEY,
    client_id INT NOT NULL REFERENCES clients(client_id),
    branch_id INT NOT NULL REFERENCES branches(branch_id),
    account_type_id INT NOT NULL REFERENCES account_types(account_type_id),
    currency_id INT NOT NULL REFERENCES currencies(currency_id),
    account_number VARCHAR(24) NOT NULL UNIQUE,
    balance NUMERIC(14,2) NOT NULL DEFAULT 0 CHECK (balance >= 0),
    opened_at DATE NOT NULL,
    account_status VARCHAR(20) NOT NULL DEFAULT 'active'
);

CREATE TABLE cards (
    card_id SERIAL PRIMARY KEY,
    account_id INT NOT NULL REFERENCES accounts(account_id),
    card_last4 CHAR(4) NOT NULL UNIQUE,
    card_type VARCHAR(20) NOT NULL,
    issued_at DATE NOT NULL,
    expires_at DATE NOT NULL,
    card_status VARCHAR(20) NOT NULL DEFAULT 'active',
    CHECK (expires_at > issued_at)
);

CREATE TABLE transaction_types (
    transaction_type_id SERIAL PRIMARY KEY,
    type_name VARCHAR(40) NOT NULL UNIQUE,
    direction VARCHAR(10) NOT NULL CHECK (direction IN ('income','expense','transfer')),
    description VARCHAR(200)
);

CREATE TABLE transactions (
    transaction_id SERIAL PRIMARY KEY,
    account_id INT NOT NULL REFERENCES accounts(account_id),
    transaction_type_id INT NOT NULL REFERENCES transaction_types(transaction_type_id),
    branch_id INT REFERENCES branches(branch_id),
    currency_id INT NOT NULL REFERENCES currencies(currency_id),
    amount NUMERIC(14,2) NOT NULL CHECK (amount > 0),
    transaction_date TIMESTAMP NOT NULL,
    transaction_status VARCHAR(20) NOT NULL DEFAULT 'completed',
    description VARCHAR(200)
);

CREATE TABLE transfers (
    transfer_id SERIAL PRIMARY KEY,
    from_account_id INT NOT NULL REFERENCES accounts(account_id),
    to_account_id INT NOT NULL REFERENCES accounts(account_id),
    transaction_id INT REFERENCES transactions(transaction_id),
    amount NUMERIC(14,2) NOT NULL CHECK (amount > 0),
    transfer_date TIMESTAMP NOT NULL,
    transfer_status VARCHAR(20) NOT NULL DEFAULT 'completed',
    CHECK (from_account_id <> to_account_id)
);

CREATE TABLE loans (
    loan_id SERIAL PRIMARY KEY,
    client_id INT NOT NULL REFERENCES clients(client_id),
    account_id INT NOT NULL REFERENCES accounts(account_id),
    loan_amount NUMERIC(14,2) NOT NULL CHECK (loan_amount > 0),
    interest_rate NUMERIC(5,2) NOT NULL CHECK (interest_rate >= 0),
    issue_date DATE NOT NULL,
    due_date DATE NOT NULL,
    loan_status VARCHAR(20) NOT NULL DEFAULT 'active',
    CHECK (due_date > issue_date)
);

CREATE TABLE loan_payments (
    loan_payment_id SERIAL PRIMARY KEY,
    loan_id INT NOT NULL REFERENCES loans(loan_id),
    payment_date DATE NOT NULL,
    amount NUMERIC(14,2) NOT NULL CHECK (amount > 0),
    payment_status VARCHAR(20) NOT NULL DEFAULT 'paid',
    payment_method VARCHAR(30) NOT NULL
);

CREATE TABLE deposit_types (
    deposit_type_id SERIAL PRIMARY KEY,
    type_name VARCHAR(50) NOT NULL UNIQUE,
    annual_rate NUMERIC(5,2) NOT NULL CHECK (annual_rate >= 0),
    minimum_term_months INT NOT NULL CHECK (minimum_term_months > 0)
);

CREATE TABLE deposits (
    deposit_id SERIAL PRIMARY KEY,
    client_id INT NOT NULL REFERENCES clients(client_id),
    account_id INT NOT NULL REFERENCES accounts(account_id),
    deposit_type_id INT NOT NULL REFERENCES deposit_types(deposit_type_id),
    principal_amount NUMERIC(14,2) NOT NULL CHECK (principal_amount > 0),
    opened_at DATE NOT NULL,
    maturity_date DATE NOT NULL,
    deposit_status VARCHAR(20) NOT NULL DEFAULT 'active',
    CHECK (maturity_date > opened_at)
);

CREATE TABLE fees (
    fee_id SERIAL PRIMARY KEY,
    account_id INT NOT NULL REFERENCES accounts(account_id),
    transaction_id INT REFERENCES transactions(transaction_id),
    fee_type VARCHAR(60) NOT NULL,
    fee_amount NUMERIC(10,2) NOT NULL CHECK (fee_amount >= 0),
    charged_at TIMESTAMP NOT NULL,
    fee_status VARCHAR(20) NOT NULL DEFAULT 'charged'
);

CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    account_id INT NOT NULL REFERENCES accounts(account_id),
    transaction_id INT REFERENCES transactions(transaction_id),
    payment_reference VARCHAR(40) NOT NULL UNIQUE,
    payment_category VARCHAR(40) NOT NULL,
    amount NUMERIC(14,2) NOT NULL CHECK (amount > 0),
    payment_date TIMESTAMP NOT NULL,
    payment_status VARCHAR(20) NOT NULL DEFAULT 'completed'
);
