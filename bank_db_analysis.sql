-- BANK DB ANALYSIS - MySQL Workbench
-- Database: bank_db
-- Tables: accounts, customers, loans, transactions

USE bank_db;

-- ================= ACCOUNT ANALYSIS =================
SELECT * FROM accounts LIMIT 5;

SELECT COUNT(*) AS total_accounts FROM accounts;

SELECT account_status, COUNT(*) AS total_accounts
FROM accounts
GROUP BY account_status;

SELECT branch, COUNT(*) AS total_accounts
FROM accounts
GROUP BY branch
ORDER BY total_accounts DESC;

SELECT * FROM accounts
WHERE account_status = 'Active';

SELECT SUM(opening_balance_ngn) AS total_opening_balance
FROM accounts;

SELECT AVG(opening_balance_ngn) AS avg_opening_balance
FROM accounts;

SELECT branch, COUNT(*) AS total_accounts
FROM accounts
GROUP BY branch
ORDER BY total_accounts DESC
LIMIT 1;

SELECT LEFT(account_open_date, 4) AS open_year, COUNT(*) AS total_accounts
FROM accounts
GROUP BY open_year
ORDER BY open_year;

-- ================= CUSTOMER ANALYSIS =================
SELECT customer_segment, COUNT(*) AS total_customers
FROM customers
GROUP BY customer_segment
ORDER BY total_customers DESC;

SELECT kyc_status, COUNT(*) AS total_customers
FROM customers
GROUP BY kyc_status
ORDER BY total_customers DESC;

SELECT gender, COUNT(*) AS total_customers
FROM customers
GROUP BY gender
ORDER BY total_customers DESC;

SELECT c.customer_segment, COUNT(a.account_id) AS total_accounts
FROM customers c
JOIN accounts a ON c.customer_id = a.customer_id
GROUP BY c.customer_segment
ORDER BY total_accounts DESC;

-- ================= LOAN ANALYSIS =================
SELECT loan_product, COUNT(*) AS total_loans
FROM loans
GROUP BY loan_product
ORDER BY total_loans DESC;

SELECT loan_product, SUM(loan_amount_ngn) AS total_amount
FROM loans
GROUP BY loan_product
ORDER BY total_amount DESC;

SELECT loan_product, AVG(interest_rate_percent) AS avg_interest_rate
FROM loans
GROUP BY loan_product
ORDER BY avg_interest_rate DESC;

SELECT COUNT(*) AS total_loans,
SUM(loan_amount_ngn) AS total_loan_value,
SUM(CASE WHEN loan_status = 'Active' THEN loan_amount_ngn ELSE 0 END) AS active_loan_value,
ROUND(SUM(CASE WHEN loan_status = 'Defaulted' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS default_rate_percent
FROM loans;

SELECT loan_status, COUNT(*) AS total_loans,
ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM loans), 2) AS percentage
FROM loans
GROUP BY loan_status;

-- ================= TRANSACTION ANALYSIS =================
SELECT transaction_type, COUNT(*) AS total_transactions
FROM transactions
GROUP BY transaction_type
ORDER BY total_transactions DESC;

SELECT transaction_type, SUM(amount_ngn) AS total_amount
FROM transactions
GROUP BY transaction_type
ORDER BY total_amount DESC;

SELECT channel, COUNT(*) AS total_transactions,
SUM(amount_ngn) AS total_amount
FROM transactions
GROUP BY channel
ORDER BY total_amount DESC;

SELECT transaction_status, COUNT(*) AS total_transactions,
SUM(amount_ngn) AS total_amount
FROM transactions
GROUP BY transaction_status
ORDER BY total_transactions DESC;

SELECT DATE_FORMAT(transaction_date, '%Y-%m') AS month,
COUNT(*) AS total_transactions,
SUM(amount_ngn) AS total_amount
FROM transactions
GROUP BY month
ORDER BY month;

SELECT COUNT(*) AS total_transactions,
SUM(amount_ngn) AS total_value,
AVG(amount_ngn) AS avg_value
FROM transactions;

SELECT transaction_status, COUNT(*) AS total_transactions,
ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM transactions), 2) AS percentage
FROM transactions
GROUP BY transaction_status;

SELECT merchant_category, COUNT(*) AS total_transactions,
SUM(amount_ngn) AS total_value
FROM transactions
GROUP BY merchant_category
ORDER BY total_value DESC;

SELECT DATE_FORMAT(transaction_date, '%Y-%m') AS month,
transaction_type,
COUNT(*) AS total_transactions,
SUM(amount_ngn) AS total_value
FROM transactions
GROUP BY month, transaction_type
ORDER BY month, total_value DESC;

SELECT branch, COUNT(*) AS total_accounts
FROM accounts
GROUP BY branch
ORDER BY total_accounts DESC;
