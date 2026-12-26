# Bank Customer Churn & Retention Analytics

An end-to-end banking analytics portfolio project built using **Excel**, **MySQL**, and **Power BI** to analyze customer behavior, account distribution, transaction & fraud trends, loan portfolio risk, customer support friction, and churn/retention drivers.

---

## Business Problem
Retail banks face continuous pressure from customer attrition, dormant accounts, card fraud, and loan defaults. The goal of this project is to consolidate multi-table banking data into an actionable executive report that helps leadership identify **at-risk segments**, **high-risk credit borrowers**, and **operational bottlenecks**, backed by prioritized recommendations.

---

## Tools & Tech Stack
* **Microsoft Excel:** Raw data cleaning, formatting, and initial exploration
* **SQL (MySQL):** 40 structured analytical queries across 4 levels (Basic SQL, Joins, Window Functions, CTEs & Business Analysis)
* **Power BI Desktop:** Star-schema data modeling, DAX measures, synced slicers (`State`, `Age Group`, `Gender`), and a 6-page interactive dashboard

---

## Dataset Schema (10 Tables)

| Table | Key Columns |
| :--- | :--- |
| **customers** | `customer_id`, `name`, `gender`, `date_of_birth`, `city`, `state`, `phone`, `email`, `occupation`, `annual_income`, `join_date`, `credit_score` |
| **accounts** | `account_id`, `customer_id`, `branch_id`, `account_type`, `balance`, `open_date`, `status` |
| **transactions** | `Transaction_Id`, `Account_Id`, `Txn_date`, `Txn_Type`, `Amount`, `Channel`, `Merchant_Category` |
| **cards** | `card_id`, `customer_id`, `account_id`, `card_type`, `issue_date`, `expiry_date`, `credit_limit`, `status` |
| **card_transactions** | `card_txn_id`, `card_id`, `txn_date`, `merchant_category`, `amount`, `is_fraud`, `card type` |
| **loans** | `loan_id`, `customer_id`, `branch_id`, `loan_type`, `loan_amount`, `interest_rate`, `term_months`, `start_date`, `status` |
| **loan_payments** | `payment_id`, `loan_id`, `payment_date`, `amount_paid`, `principal_component`, `interest_component`, `late_payment_flag` |
| **support_tickets** | `customer_id`, `issue_type`, `date_opened`, `date_resolved`, `status`, `satisfaction_score`, `Platfrom` |
| **branches** | `branch_id`, `branch_name` |
| **employees** | `employee_id`,	`name`,	`branch_id`	,`role`,`	hire_date`,`	salary`


---

## SQL Analysis (`BANK CUSTOMER CHURN & RETENTION ANALYTICS SQL.sql`)
* **Level 1 — Business Understanding & Basic SQL (Q01–Q10):** Customer count, gender/state distribution, average income & credit score, account types & balances, branch summary, peak acquisition year.
* **Level 2 — Joins & Banking Analysis (Q11–Q20):** Multi-account customers, top 10 depositors, monthly transaction trends, channel & merchant breakdown, card issuance, fraud counts/value, loan disbursements & repayments.
* **Level 3 — Advanced SQL & Business Insights (Q21–Q30):** Latest transaction per customer (`ROW_NUMBER`), top 5 customers per state (`DENSE_RANK`), credit-score and loan-size bucketing, support ticket satisfaction analysis.
* **Level 4 — SQL & Business Analysis (Q31–Q40):** Last qualifying activity date across account & card transactions (`UNION ALL`), above-average income/balance filters, unpaid loans, late-payment percentage by loan type, running totals, monthly loan disbursement ranking, and double-count-safe branch loan vs. repayment aggregation.

---

## Dashboard Overview (6 Interactive Pages)

1. **Executive Summary:** High-level KPIs (60K customers, 95K accounts, 81.42% retention rate), yearly transaction trend, top states, and churn distribution.
2. **Customer & Account:** Balance, credit score distribution, account type split, age groups, occupation breakdown, and gender ratio.
3. **Transaction & Fraud Analysis:** 1.05M transactions, channel performance (UPI, Online Banking, Branch, Mobile App, ATM, POS), merchant categories, and fraud tracking (5K fraud txns worth ₹10M).
4. **Loan & Customer Service Analysis:** 22K loans (₹9.21bn disbursed), loan status breakdown, monthly disbursement trend, 72K late payments, and 25K support tickets by issue type.
5. **Churn & Retention Analysis:** 100% stacked churn views across State, Age Group, Account Type, and At-Risk customers by Occupation.
6. **Key Insights & Recommendations:** Consulting-style summary linking data-backed insights to prioritized actions, owners, timelines, and target KPIs.

### Power BI Dashboard Preview

[View Complete Power BI Dashboard (PDF)](Power%20bi%20Images.pdf)
---
## Key Performance Indicators (KPIs)

| KPI | Value |
|---|---:|
| Total Customers | 60K |
| Active Customers | 34K |
| At-Risk Customers | 11K |
| Churned Customers | 10K |
| Never Transacted Customers | 4K |
| Customer Churn Rate | 17.27% |
| Customer Retention Rate | 81.42% |


## Key Insights & Recommendations
* **Retention Risk:** Combined **Churned (10.36K / 17.27%)** and **At-Risk (11.09K / 18.48%)** segments represent **~35.75%** of the base, putting Savings-heavy deposits (**48K accounts**, **₹1.18bn**) under risk. *Action:* Proactive outreach and targeted fee waivers for 11K At-Risk customers within 30 days (**Target: -20% At-Risk**).
* **Fraud & Support Friction:** **Card Blocked (2.6K)** and **Fraud Reports (2.5K)** lead 25K support tickets; **5K fraud transactions (₹10M)** were flagged. *Action:* Real-time fraud alerts and instant in-app card-block self-service within 45 days (**Target: -15% fraud txns, -20% tickets**).
* **Credit Risk:** Over **20K customers** have a credit score **Below 500**, with **₹662.74M Defaulted** and **₹256.84M Written Off**. *Action:* Stricter underwriting and early-warning alerts within 60 days (**Target: defaults < 5% of book**).
* **Dormant Accounts:** **4.21K customers (7.02%)** have never transacted. *Action:* Onboarding nudges and first-transaction incentives within 30 days (**Target: activate 25%**).

---

## How to Run
1. Download `BANK CUSTOMER CHURN & RETENTION ANALYTICS.pbix` and open it in **Power BI Desktop**.
2. Execute `BANK CUSTOMER CHURN & RETENTION ANALYTICS.sql` in **MySQL** against your imported banking schema.
3. View the complete dashboard using the Power BI Dashboard Preview link above.
