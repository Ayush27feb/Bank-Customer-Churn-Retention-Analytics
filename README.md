# Bank Customer Churn & Retention Analytics

An end-to-end portfolio project using **Excel**, **MySQL** and **Power BI** to study customer activity, transactions, card fraud, loans and customer support for a retail bank.

> **Note:** This project uses a practice dataset that appears to be synthetic. The findings show the analysis approach and do not describe any real bank.

---

## Business Problem
Retail banks lose value when customers stop transacting. This project answers:

1. How many customers are Active, At Risk, Churned or have never transacted?
2. Does churn differ by state, age group or account type?
3. Where are the fraud, loan and support problem areas?

---

## Solution
A 6-page Power BI dashboard that classifies customers by transaction activity and tracks fraud, loans and support tickets, so a retention team knows whom to contact first.

---

## Churn Definition
Churn is based on the last account or card transaction, measured from the latest transaction date in the data (**30 June 2026**).

| Status | Rule |
|---|---|
| Active | Last transaction within 90 days |
| At Risk | 91 to 180 days ago |
| Churned | More than 180 days ago |
| Never Transacted | No transaction on record |

The 90 and 180 day limits are assumptions made for this project. The classification is built in DAX.

---

## Key Results

| Status | Customers | % of customers who transacted (55,786) |
|---|---:|---:|
| Active | 34,332 | 61.54% |
| At Risk | 11,090 | 19.88% |
| Churned | 10,364 | 18.58% |

* **Retention rate** (Active + At Risk): **81.42%**
* **Never transacted:** 4,214 of 60,000 customers (7.02%)

---

## Key Insights
* **Churn is spread evenly:** the major segments show very similar churn mixes, so demographics alone are not enough to target retention.
* **Retention opportunity:** 11,090 At Risk customers are the first group to contact.
* **Activation gap:** 4,214 customers have no transaction at all.
* **Fraud:** 5,223 card transactions (0.50%) are flagged as fraud, worth about ₹9.6M. ATM Withdrawal and Entertainment have the highest counts, though categories are close.
* **Loans:** Defaulted and Written Off loans make up about 10% of loan value. The rate is similar across credit score bands.
* **Support:** About 20% of 25,000 tickets are Open or Escalated.

## Suggested Actions
* Run an outreach campaign for At Risk customers and compare it with a control group.
* Send first-transaction reminders to customers who have never transacted.
* Review why credit score does not separate defaulters before changing lending rules.
* Clear the Open and Escalated ticket backlog.

---

## Tools
* **Excel:** data cleaning and initial exploration
* **MySQL:** 40 queries (basics, joins, window functions, CTEs)
* **Power BI:** data modeling, DAX measures, slicers and a 6-page dashboard

---

## Dataset (10 Tables)

| Table | Key Columns |
|---|---|
| customers | customer_id, gender, date_of_birth, state, occupation, annual_income, join_date, credit_score |
| accounts | account_id, customer_id, branch_id, account_type, balance, open_date, status |
| transactions | Transaction_Id, Account_Id, Txn_date, Txn_Type, Amount, Channel, Merchant_Category |
| cards | card_id, customer_id, account_id, card_type, credit_limit, status |
| card_transactions | card_txn_id, card_id, txn_date, merchant_category, amount, is_fraud |
| loans | loan_id, customer_id, branch_id, loan_type, loan_amount, interest_rate, start_date, status |
| loan_payments | payment_id, loan_id, payment_date, amount_paid, late_payment_flag |
| support_tickets | customer_id, issue_type, date_opened, date_resolved, status, satisfaction_score |
| branches | branch_id, branch_name, city, state |
| employees | employee_id, branch_id, role, hire_date, salary |

### Known Data Limitations
* The customers CSV has 1,244 records with gender "Other". The dashboard shows them split between Male and Female.
* Some transactions are dated before the account opening date, and some accounts before the customer joining date.
* Both transaction files contain exactly 1,048,575 rows, which is Excel's row limit, so they may be truncated.
* Open and Escalated tickets also have a resolved date.
* 2026 covers January to June only.

---

## Files
* [Dashboard preview (PDF)](Dashboard%20PDF.pdf)
* [Power BI file](BANK%20CUSTOMER%20CHURN%20ANALYSIS.pbix)
* [SQL queries](BANK%20CUSTOMERS.%20SQL.sql)

## How to Run
1. Create a MySQL database named `Banking` and import the CSV files, using the table names listed above.
2. Run `USE Banking;`, then run `BANK CUSTOMERS. SQL.sql`.
3. Open `BANK CUSTOMER CHURN ANALYSIS.pbix` in Power BI Desktop. To refresh, point it to your MySQL server.
