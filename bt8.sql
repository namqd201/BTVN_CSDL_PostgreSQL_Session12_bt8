-- Tạo bảng accounts
CREATE TABLE accounts (
    account_id SERIAL PRIMARY KEY,
    account_name VARCHAR(50) NOT NULL,
    balance NUMERIC(12,2) NOT NULL
);

INSERT INTO accounts (account_name, balance) VALUES ('User 1', 100.00);

BEGIN;

SELECT balance FROM accounts WHERE account_id = 1;

BEGIN;

UPDATE accounts SET balance = 150.00 WHERE account_id = 1;

COMMIT;

SELECT balance FROM accounts WHERE account_id = 1;

COMMIT;