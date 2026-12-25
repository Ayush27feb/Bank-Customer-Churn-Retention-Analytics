/*==============================================================================
  BANKING ANALYTICS — SQL PROJECT

==============================================================================*/

-- USE Banking;

/*==============================================================================
  LEVEL 1 — BUSINESS UNDERSTANDING & BASIC SQL
==============================================================================*/

-- Q01. How many total customers are registered with the bank?
SELECT
    COUNT(customer_id) AS Total_Customers
FROM customers;

-- Q02. What is the gender-wise distribution of customers?
SELECT
    gender,
    COUNT(customer_id) AS Customer_Distribution
FROM customers
GROUP BY gender
ORDER BY Customer_Distribution DESC;

-- Q03. How many customers belong to each state?
SELECT
    state,
    COUNT(customer_id) AS State_Wise_Customers
FROM customers
GROUP BY state
ORDER BY State_Wise_Customers DESC;

-- Q04. What is the average annual income for each occupation?
SELECT
    occupation,
    ROUND(AVG(annual_income), 2) AS Average_Annual_Income
FROM customers
GROUP BY occupation
ORDER BY Average_Annual_Income DESC;

-- Q05. What is the average credit score of customers?
SELECT
    ROUND(AVG(credit_score), 2) AS Average_Credit_Score
FROM customers;

-- Q06. How many accounts are there for each account type?
SELECT
    account_type,
    COUNT(account_id) AS Number_Of_Accounts
FROM accounts
GROUP BY account_type
ORDER BY Number_Of_Accounts DESC;

-- Q07. What is the distribution of accounts by account status?
SELECT
    status AS Account_Status,
    COUNT(account_id) AS Number_Of_Accounts
FROM accounts
GROUP BY status
ORDER BY Number_Of_Accounts DESC;

-- Q08. What are the total and average account balances for each account type?
SELECT
    account_type,
    SUM(balance) AS Total_Account_Balance,
    ROUND(AVG(balance), 2) AS Average_Account_Balance
FROM accounts
GROUP BY account_type
ORDER BY Total_Account_Balance DESC;

-- Q09. What are the total number of accounts and total account balance for each branch?
SELECT
    b.branch_id,
    b.branch_name,
    COUNT(a.account_id) AS Total_Accounts,
    COALESCE(SUM(a.balance), 0) AS Total_Account_Balance
FROM branches AS b
LEFT JOIN accounts AS a
    ON b.branch_id = a.branch_id
GROUP BY b.branch_id, b.branch_name
ORDER BY Total_Accounts DESC, b.branch_name;

-- Q10. In which year did the bank acquire the highest number of customers?
SELECT
    YEAR(join_date) AS Customer_Join_Year,
    COUNT(customer_id) AS Number_Of_Customers
FROM customers
GROUP BY YEAR(join_date)
ORDER BY Number_Of_Customers DESC, Customer_Join_Year DESC
LIMIT 1;

/*==============================================================================
  LEVEL 2 — JOINS & BANKING ANALYSIS
==============================================================================*/

-- Q11. How many accounts does each customer have?
SELECT
    c.customer_id,
    c.name,
    COUNT(a.account_id) AS Total_Accounts
FROM customers AS c
LEFT JOIN accounts AS a
    ON c.customer_id = a.customer_id
GROUP BY c.customer_id, c.name
ORDER BY Total_Accounts DESC, c.customer_id;

-- Q12. Who are the top 10 customers based on their total account balance?
SELECT
    c.customer_id,
    c.name,
    SUM(a.balance) AS Total_Account_Balance
FROM customers AS c
INNER JOIN accounts AS a
    ON c.customer_id = a.customer_id
GROUP BY c.customer_id, c.name
ORDER BY Total_Account_Balance DESC
LIMIT 10;

-- Q13. What are the monthly transaction amounts and transaction counts?
SELECT
    YEAR(t.Txn_date) AS Transaction_Year,
    MONTH(t.Txn_date) AS Month_Number,
    MONTHNAME(t.Txn_date) AS Transaction_Month,
    COUNT(t.Transaction_Id) AS Transaction_Count,
    SUM(t.Amount) AS Total_Transaction_Amount
FROM transactions AS t
GROUP BY
    YEAR(t.Txn_date),
    MONTH(t.Txn_date),
    MONTHNAME(t.Txn_date)
ORDER BY Transaction_Year, Month_Number;

-- Q14. What is the total transaction value for each transaction channel?
SELECT
    channel,
    SUM(amount) AS Total_Transaction_Value
FROM transactions
GROUP BY channel
ORDER BY Total_Transaction_Value DESC;

-- Q15. What is the transaction analysis by merchant category?
SELECT
    merchant_category,
    COUNT(Transaction_Id) AS Transaction_Count,
    SUM(amount) AS Total_Transaction_Amount,
    ROUND(AVG(amount), 2) AS Average_Transaction_Amount
FROM transactions
GROUP BY merchant_category
ORDER BY Total_Transaction_Amount DESC;

-- Q16. How many cards have been issued for each card type?
SELECT
    card_type,
    COUNT(card_id) AS Cards_Issued
FROM cards
GROUP BY card_type
ORDER BY Cards_Issued DESC;

-- Q17. How many fraudulent transactions occurred, and what is their total transaction amount?
SELECT
    COUNT(card_txn_id) AS Fraudulent_Transaction_Count,
    COALESCE(SUM(amount), 0) AS Total_Fraudulent_Transaction_Amount
FROM card_transactions
WHERE is_fraud = 1;

-- Q18. What are the total loan amounts and average interest rates for each loan type?
SELECT
    loan_type,
    SUM(loan_amount) AS Total_Loan_Amount,
    ROUND(AVG(interest_rate), 2) AS Average_Interest_Rate
FROM loans
GROUP BY loan_type
ORDER BY Total_Loan_Amount DESC;

-- Q19. What is the total repayment amount for each loan?
SELECT
    l.loan_id,
    l.loan_type,
    l.loan_amount,
    COALESCE(SUM(p.amount_paid), 0) AS Total_Repayment_Amount
FROM loans AS l
LEFT JOIN loan_payments AS p
    ON l.loan_id = p.loan_id
GROUP BY l.loan_id, l.loan_type, l.loan_amount
ORDER BY Total_Repayment_Amount DESC;

-- Q20. What is the total loan disbursement amount for each branch?
SELECT
    b.branch_id,
    b.branch_name,
    COALESCE(SUM(l.loan_amount), 0) AS Total_Loan_Amount
FROM branches AS b
LEFT JOIN loans AS l
    ON b.branch_id = l.branch_id
GROUP BY b.branch_id, b.branch_name
ORDER BY Total_Loan_Amount DESC;

/*==============================================================================
  LEVEL 3 — ADVANCED SQL & BUSINESS INSIGHTS
==============================================================================*/

-- Q21. What is the latest transaction made by each customer?
SELECT
    customer_id,
    name,
    transaction_id,
    txn_date AS Latest_Transaction_Date,
    amount AS Latest_Transaction_Amount
FROM (
    SELECT
        c.customer_id,
        c.name,
        t.Transaction_Id AS transaction_id,
        t.Txn_date,
        t.Amount AS amount,
        ROW_NUMBER() OVER (
            PARTITION BY c.customer_id
            ORDER BY t.Txn_date DESC, t.Transaction_Id DESC
        ) AS row_num
    FROM customers AS c
    INNER JOIN accounts AS a
        ON c.customer_id = a.customer_id
    INNER JOIN transactions AS t
        ON a.account_id = t.Account_Id
) AS ranked_transactions
WHERE row_num = 1
ORDER BY Latest_Transaction_Date DESC;

-- Q22. Who are the top 5 customers in each state based on their total account balance?
SELECT
    customer_id,
    name,
    state,
    total_balance,
    state_rank
FROM (
    SELECT
        c.customer_id,
        c.name,
        c.state,
        SUM(a.balance) AS total_balance,
        DENSE_RANK() OVER (
            PARTITION BY c.state
            ORDER BY SUM(a.balance) DESC
        ) AS state_rank
    FROM customers AS c
    INNER JOIN accounts AS a
        ON c.customer_id = a.customer_id
    GROUP BY c.customer_id, c.name, c.state
) AS ranked_customers
WHERE state_rank <= 5
ORDER BY state, state_rank, total_balance DESC;

-- Q23. Find customers who have more than one active bank account?
SELECT
    c.customer_id,
    c.name,
    COUNT(a.account_id) AS Active_Accounts
FROM customers AS c
INNER JOIN accounts AS a
    ON c.customer_id = a.customer_id
WHERE a.status = 'Active'
GROUP BY c.customer_id, c.name
HAVING COUNT(a.account_id) > 1
ORDER BY Active_Accounts DESC;

-- Q24. Which customers have multiple bank accounts?
SELECT
    c.customer_id,
    c.name,
    COUNT(a.account_id) AS Total_Accounts
FROM customers AS c
INNER JOIN accounts AS a
    ON c.customer_id = a.customer_id
GROUP BY c.customer_id, c.name
HAVING COUNT(a.account_id) > 1
ORDER BY Total_Accounts DESC;

-- Q25. How many customers fall into Low, Medium, and High credit score categories?
-- Note: These credit-score ranges are analyst-defined for this project.
SELECT
    CASE
        WHEN credit_score < 600 THEN 'Low'
        WHEN credit_score BETWEEN 600 AND 699 THEN 'Medium'
        ELSE 'High'
    END AS Credit_Category,
    COUNT(*) AS Total_Customers
FROM customers
GROUP BY Credit_Category
ORDER BY Total_Customers DESC;

-- Q26. Which branches have the highest number of employees?
SELECT
    b.branch_id,
    b.branch_name,
    COUNT(e.employee_id) AS Total_Employees
FROM branches AS b
INNER JOIN employees AS e
    ON b.branch_id = e.branch_id
GROUP BY b.branch_id, b.branch_name
ORDER BY Total_Employees DESC
LIMIT 1;

-- Q27. Find the top 5 customers based on their total loan amount?
SELECT
    c.customer_id,
    c.name,
    SUM(l.loan_amount) AS Total_Loan_Amount
FROM customers AS c
INNER JOIN loans AS l
    ON c.customer_id = l.customer_id
GROUP BY c.customer_id, c.name
ORDER BY Total_Loan_Amount DESC
LIMIT 5;

-- Q28. What is the average customer satisfaction score for each issue type?
SELECT
    issue_type,
    ROUND(AVG(satisfaction_score), 2) AS Average_Satisfaction_Score
FROM support_tickets
GROUP BY issue_type
ORDER BY Average_Satisfaction_Score DESC;

-- Q29. Which customers have low satisfaction scores?
SELECT DISTINCT
    c.customer_id,
    c.name
FROM customers AS c
INNER JOIN support_tickets AS s
    ON c.customer_id = s.customer_id
WHERE s.satisfaction_score <= 2
ORDER BY c.customer_id;

-- Q30. How many loans are classified as Small, Medium, and Large based on loan amount?
-- Note: These loan-amount thresholds are analyst-defined for this project.
SELECT
    CASE
        WHEN loan_amount < 500000 THEN 'Small'
        WHEN loan_amount <= 2500000 THEN 'Medium'
        ELSE 'Large'
    END AS Loan_Category,
    COUNT(*) AS Total_Loans
FROM loans
GROUP BY Loan_Category
ORDER BY Total_Loans DESC;

/*==============================================================================
  LEVEL 4 — SQL & BUSINESS ANALYSIS
==============================================================================*/

-- Q31. What is the last qualifying activity date for each customer?
-- Qualifying activity: positive-value account transactions and card transactions.
WITH customer_activity AS (
    SELECT
        a.customer_id,
        t.Txn_date AS Activity_Date
    FROM accounts AS a
    INNER JOIN transactions AS t
        ON a.account_id = t.Account_Id
    WHERE t.Amount > 0

    UNION ALL

    SELECT
        ca.customer_id,
        ct.txn_date AS Activity_Date
    FROM cards AS ca
    INNER JOIN card_transactions AS ct
        ON ca.card_id = ct.card_id
    WHERE ct.amount > 0
)
SELECT
    c.customer_id,
    c.name,
    MAX(activity.Activity_Date) AS Last_Qualifying_Activity_Date
FROM customers AS c
LEFT JOIN customer_activity AS activity
    ON c.customer_id = activity.customer_id
GROUP BY c.customer_id, c.name
ORDER BY Last_Qualifying_Activity_Date DESC;

-- Q32. Find customers whose annual income is greater than the overall average annual income of all customers?
SELECT
    customer_id,
    name,
    annual_income
FROM customers
WHERE annual_income > (
    SELECT AVG(annual_income)
    FROM customers
)
ORDER BY annual_income DESC;

-- Q33. Find bank accounts whose balance is greater than the overall average account balance?
SELECT
    account_id,
    balance
FROM accounts
WHERE balance > (
    SELECT AVG(balance)
    FROM accounts
)
ORDER BY balance DESC;

-- Q34. Find loans for which no repayment has been recorded?
SELECT
    l.loan_id,
    l.customer_id,
    l.loan_type,
    l.loan_amount
FROM loans AS l
LEFT JOIN loan_payments AS lp
    ON l.loan_id = lp.loan_id
WHERE lp.loan_id IS NULL
ORDER BY l.loan_id;

-- Q35. Find customers who have both a bank card and a loan?
SELECT
    c.customer_id,
    c.name
FROM customers AS c
WHERE EXISTS (
    SELECT 1
    FROM cards AS ca
    WHERE ca.customer_id = c.customer_id
)
AND EXISTS (
    SELECT 1
    FROM loans AS l
    WHERE l.customer_id = c.customer_id
)
ORDER BY c.customer_id;

-- Q36. Calculate the late loan payment percentage for each loan type?
SELECT
    l.loan_type,
    COUNT(lp.payment_id) AS Total_Payments,
    SUM(CASE
        WHEN lp.late_payment_flag = 1 THEN 1
        ELSE 0
    END) AS Late_Payments,
    COALESCE(
        ROUND(
            100.0 * SUM(CASE
                WHEN lp.late_payment_flag = 1 THEN 1
                ELSE 0
            END) / NULLIF(COUNT(lp.payment_id), 0),
            2
        ),
        0
    ) AS Late_Payment_Percentage
FROM loans AS l
LEFT JOIN loan_payments AS lp
    ON l.loan_id = lp.loan_id
GROUP BY l.loan_type
ORDER BY Late_Payment_Percentage DESC;

-- Q37. Find transactions whose amount is greater than that customer's average transaction amount?
SELECT
    customer_id,
    transaction_id,
    account_id,
    txn_date,
    amount,
    ROUND(customer_average_amount, 2) AS Customer_Average_Transaction_Amount
FROM (
    SELECT
        a.customer_id,
        t.Transaction_Id AS transaction_id,
        t.Account_Id AS account_id,
        t.Txn_date AS txn_date,
        t.Amount AS amount,
        AVG(t.Amount) OVER (
            PARTITION BY a.customer_id
        ) AS customer_average_amount
    FROM accounts AS a
    INNER JOIN transactions AS t
        ON a.account_id = t.Account_Id
) AS customer_transaction_analysis
WHERE amount > customer_average_amount
ORDER BY customer_id, amount DESC;

-- Q38. Calculate the running total of transaction amounts for each account, ordered by transaction date?
SELECT
    Account_Id AS account_id,
    Transaction_Id AS transaction_id,
    Txn_date,
    Amount,
    SUM(Amount) OVER (
        PARTITION BY Account_Id
        ORDER BY Txn_date ASC, Transaction_Id ASC
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS Running_Total
FROM transactions
ORDER BY account_id, Txn_date, transaction_id;

-- Q39. Calculate the monthly loan disbursement trend and identify the month with the highest disbursement?
-- Note: loans.start_date is used as a proxy because disbursement_date is not in the supplied schema.
WITH monthly_loans AS (
    SELECT
        YEAR(start_date) AS Loan_Year,
        MONTH(start_date) AS Month_Number,
        MONTHNAME(start_date) AS Loan_Month,
        COUNT(loan_id) AS Total_Loans,
        SUM(loan_amount) AS Total_Disbursed_Amount
    FROM loans
    GROUP BY
        YEAR(start_date),
        MONTH(start_date),
        MONTHNAME(start_date)
),
ranked_monthly_loans AS (
    SELECT
        monthly_loans.*,
        DENSE_RANK() OVER (
            ORDER BY Total_Disbursed_Amount DESC
        ) AS Disbursement_Rank
    FROM monthly_loans
)
SELECT
    Loan_Year,
    Month_Number,
    Loan_Month,
    Total_Loans,
    Total_Disbursed_Amount,
    Disbursement_Rank,
    CASE
        WHEN Disbursement_Rank = 1 THEN 'Highest Month'
        ELSE ''
    END AS Month_Status
FROM ranked_monthly_loans
ORDER BY Loan_Year, Month_Number;

-- Q40. Calculate total loan disbursement and total repayment collected for each branch without double-counting loan amounts?
-- Loans and repayments are aggregated separately before joining to prevent row multiplication.
SELECT
    b.branch_id,
    b.branch_name,
    COALESCE(loan_summary.Total_Disbursed, 0) AS Total_Loan_Disbursement,
    COALESCE(repayment_summary.Total_Repaid, 0) AS Total_Repayment_Collected
FROM branches AS b
LEFT JOIN (
    SELECT
        branch_id,
        SUM(loan_amount) AS Total_Disbursed
    FROM loans
    GROUP BY branch_id
) AS loan_summary
    ON b.branch_id = loan_summary.branch_id
LEFT JOIN (
    SELECT
        l.branch_id,
        SUM(lp.amount_paid) AS Total_Repaid
    FROM loans AS l
    INNER JOIN loan_payments AS lp
        ON l.loan_id = lp.loan_id
    GROUP BY l.branch_id
) AS repayment_summary
    ON b.branch_id = repayment_summary.branch_id
ORDER BY Total_Loan_Disbursement DESC;

/*==============================================================================
  END OF BANKING ANALYTICS SQL PROJECT
==============================================================================*/
