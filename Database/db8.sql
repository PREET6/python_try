

START TRANSACTION;

UPDATE bank_accounts
SET balance = balance - 500
WHERE account_id = 1;

UPDATE bank_accounts
SET balance = balance + 500
WHERE account_id =2;

COMMIT;

SELECT * FROM bank_accounts;