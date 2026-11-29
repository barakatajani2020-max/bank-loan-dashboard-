use bank_db;
-- account analysis
-- what do the first accounts look like?
select * from accounts limit 5;
-- how many customers do we have
select count(*)from accounts; 
-- how many are active vs closed
select account_status, count(*) from accounts
group by account_status;
-- how many account are in each branch
select branch, count(*) from accounts
group by branch;
-- show only the active account
select * from accounts
where account_status ='active';
-- what is the total opening balance in bank
select sum(opening_balance_ngn) from accounts;
-- how many customers per branch
select branch, count(*) from accounts group by branch;
-- whats the average opening balance
select avg(opening_balance_ngn) from accounts;
-- which branch has the most customers
select branch, count(*) from accounts group by branch order by
count(*) desc  limit 1;
-- how many customers opened an account in each year
select left(account_open_date, 4) as open_year, count(*) from accounts group by open_year;
-- customers analysis
-- count customers by segment
select customer_segment, count(*) as total_customers from customers group by customer_segment order by total_customers desc;
--  count customers by  kyc status
select kyc_status, count(*) as total_customers from customers group by kyc_status order by total_customers desc;
-- count customers by gender
select gender, count(*) as total_customers from customers group by gender order by total_customers desc;
-- loan analysis
-- count loans by loan type
select 
loan_product, 
COUNT(*) as 
total_loans 
FROM loans 
GROUP BY 
loan_product
 ORDER BY
 total_loans desc;
-- total loan amount by loan product
SELECT
loan_product,
SUM(loan_Amount_NGN) AS
total_amount
FROM
loans
GROUP BY
loan_product
ORDER BY
total_amount DESC;
-- Average Interest Rate By Loan Product
SELECT
loan_product,
AVG(interest_rate_percent) AS
avg_interest_rate
FROM
loans
GROUP BY
loan_product
ORDER BY
avg_interest_rate DESC;
DESCRIBE TRANSACTIONS;
-- TRANSACTIONS ANALYSIS
-- count transaction by transaction type
SELECT
transaction_type,
COUNT(*) as total_transactions
FROM
transactions
GROUP BY
transaction_type
ORDER BY
Total_transactions DESC;
-- Total amount by trasaction type
SELECT
transaction_type,
SUM(amount_ngn) as total_amount
FROM
transactions
GROUP BY
transaction_type
ORDER BY
total_amount DESC;
-- total amount by channel
SELECT
channel,
COUNT(*) AS TOTAL_transactions,
SUM(amount_ngn) AS total_amount
FROM
transactions
GROUP BY
channel
ORDER BY
total_amount DESC;
-- Transaction By Status
SELECT
transaction_status,
COUNT(*) as total_transactions, SUM(amount_ngn) as total_amount
FROM
transactions
GROUP BY
transaction_status
ORDER BY
total_transactions DESC;
-- monthly trend
SELECT
DATE_FORMAT(transaction_date, '%y-%m') as month,
COUNT(*) AS total_transactions,
SUM(amount_ngn) AS total_amount
FROM
transactions
GROUP BY
month
ORDER BY
MONTH;
SELECT 'TABLE', 'COLUMN', DESCRIPTION FROM DATA_DICTIONARY;
select * from data_dictionary;
SELECT * FROM bank_db.`project guide`;
-- TOTAL TRANSACTIONS+TOTAL VALUE+AVERAGE VALUE
SELECT COUNT(*) AS TOTAL_TRANSACTIONS,
SUM(amount_NGN) AS total_value,
avg(Amount_NGN) AS Avg_Value FROM TRANSACTIONS;
-- SUCCESFUL TRANSACTION RATIO
SELECT transaction_status,
COUNT(*) AS TOTAL_TRANSACTIONS,
ROUND(COUNT(*) *100.000/(SELECT COUNT(*) FROM transactions),2) AS Percentage from transactions
group by transaction_status;
-- total fees
SELECT COUNT(*) AS TOTAL_TRANSACTIONS,
SUM(FEE_NGN) AS TOTAL_FEES,
AVG(FEE_NGN) AS AVG_FEE
FROM TRANSACTIONS;
-- LOAN SUMMARY
SELECT COUNT(*) AS total_loans,
SUM(Loan_Amount_NGN) AS total_loan_value,
SUM(CASE WHEN Loan_Status = 'Active' THEN Loan_Amount_NGN ELSE 0 END) AS active_loan_value,
ROUND(SUM(CASE WHEN Loan_Status = 'Defaulted' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS default_rate_percent
FROM loans;
-- BY CHANNEL
SELECT Channel,
COUNT(*) AS total_transactions,
SUM(Amount_NGN) AS total_value
FROM transactions
GROUP BY Channel
ORDER BY total_value DESC;
-- BY MERCHANT CATEGORY
SELECT Merchant_Category,
COUNT(*) AS total_transactions,
SUM(Amount_NGN) AS total_value
FROM transactions
GROUP BY Merchant_Category
ORDER BY total_value DESC;
-- BY MONTH AND TYPE
SELECT DATE_FORMAT(transaction_date, '%Y-%m') AS month,
transaction_type,
COUNT(*) AS total_transactions,
SUM(Amount_NGN) AS total_value
FROM transactions
GROUP BY month, transaction_type
ORDER BY month, total_value DESC;
-- BY CUSTOMER SEGMENT
SELECT c.Customer_Segment,
COUNT(a.Account_ID) AS total_accounts
FROM customers c
JOIN accounts a ON c.Customer_ID = a.Customer_ID
GROUP BY c.Customer_Segment
ORDER BY total_accounts DESC;
-- LOAN STATUS SHARE
SELECT Loan_Status,
COUNT(*) AS total_loans,
ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM loans), 2) AS percentage
FROM loans
GROUP BY Loan_Status;
-- BY BRANCH
SELECT Branch,
COUNT(*) AS total_accounts
FROM accounts
GROUP BY Branch
ORDER BY total_accounts DESC;
SHOW COLUMNS FROM transactions;
SELECT COUNT(*) AS total_transactions,
SUM(Transaction_Fee_NGN) AS total_fees
FROM transactions;
SELECT Branch,
COUNT(*) AS total_accounts
FROM accounts
GROUP BY Branch
ORDER BY total_accounts DESC;
