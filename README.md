# Digital Payment Fraud Detection — SQL Project

![MySQL](https://img.shields.io/badge/SQL-MySQL-blue?logo=mysql&logoColor=white)
![Project](https://img.shields.io/badge/Project-Data%20Analytics-orange)
![Status](https://img.shields.io/badge/Status-Completed-success)

## Project Overview

This project analyses digital payment transactions using **MySQL** to explore fraudulent transaction patterns. I used SQL to examine transaction amounts, payment modes, customer activity, device locations, transaction hours, and IP risk scores.

The goal is to turn transaction data into useful business information that can help a payment company monitor suspicious activity and understand where fraud risk may be higher.

> **Fraud label used in this project:** `fraud_label = 1` represents a fraudulent transaction, and `fraud_label = 0` represents a non-fraudulent transaction.

## Project Objectives

- Measure the total number of transactions and fraudulent transactions.
- Compare fraud and non-fraud transaction amounts.
- Analyse transaction volume and fraud rates by payment mode.
- Identify customers with high fraudulent transaction counts and amounts.
- Compare fraudulent activity across device locations and transaction hours.
- Examine average IP risk scores for fraud and non-fraud transactions.
- Calculate each payment mode's contribution to the total fraud amount.

## Tools & Technologies

| Tool / Technology | Purpose |
|---|---|
| MySQL | Run SQL queries and analyse transaction data |
| SQL | Filter, group, aggregate, rank, and compare transaction records |
| GitHub | Store and document the project |

## SQL Skills Demonstrated

- Filtering with `WHERE`
- Grouping with `GROUP BY`
- Sorting with `ORDER BY` and limiting results with `LIMIT`
- Aggregate functions: `COUNT()`, `SUM()`, `AVG()`
- Rounding results with `ROUND()`
- Conditional calculations with `CASE WHEN`
- Filtering grouped results with `HAVING`
- Subqueries and nested subqueries
- Common Table Expressions (CTEs)
- Window functions: `RANK()`, `DENSE_RANK()`, and `SUM() OVER()`

## Business Questions Solved

The SQL script contains 20 business questions, organised below for easier review.

<details>
<summary><strong>1. Basic Transaction Analysis — Questions 1–7</strong></summary>

1. How many total transactions are in the dataset?
2. How many transactions are marked as fraud?
3. What is the average transaction amount for non-fraud transactions?
4. What is the total transaction amount for fraud transactions?
5. Which payment mode has the highest number of transactions?
6. What is the average IP risk score for fraud transactions?
7. What is the average IP risk score for non-fraud transactions?

</details>

<details>
<summary><strong>2. Fraud Pattern Analysis — Questions 8–14</strong></summary>

8. Which transaction hour has the highest fraud rate?
9. Which device location has the highest number of fraudulent transactions?
10. What is the total number of fraudulent transactions for each payment mode, ordered from highest to lowest?
11. What percentage of transactions are fraudulent for each payment mode?
12. What is the average transaction amount for fraud and non-fraud transactions?
13. Which five customers have made the highest number of fraudulent transactions?
14. What is the total fraudulent transaction amount for each device location?

</details>

<details>
<summary><strong>3. Advanced SQL Analysis — Questions 15–20</strong></summary>

15. Which customers have a fraudulent transaction count greater than the average fraud count per customer?
16. Which three customers have the highest total fraudulent transaction amount?
17. How do device locations rank by their total fraudulent transaction amount?
18. Which payment modes have a fraud rate higher than the overall fraud rate?
19. What percentage of the total fraudulent transaction amount comes from each payment mode?
20. Which payment mode has the highest average IP risk score for fraudulent transactions?

</details>

## Analysis Areas

| Analysis area | What I examined |
|---|---|
| Transaction analysis | Total transactions, fraud counts, and transaction amounts |
| Payment mode analysis | Transaction volume, fraud rate, and contribution to fraud amount |
| Customer analysis | Customers with high fraud counts and total fraud amounts |
| Location analysis | Fraud counts and amounts by device location |
| Time analysis | Fraud rate across transaction hours |
| IP risk analysis | Average IP risk scores for fraudulent and non-fraudulent transactions |

## What I Learned

Through this project, I practised how to:

- Convert business questions into SQL queries.
- Use aggregate functions to summarise transaction data.
- Apply subqueries and CTEs to solve multi-step problems.
- Use window functions to rank customers and locations.
- Calculate fraud rates and percentage contributions.
- Explain SQL results in a business context.

## Conclusion

This project helped me strengthen my practical SQL skills and understand how transaction data can be analysed to explore digital payment fraud patterns. It gave me hands-on practice with both foundational and advanced SQL concepts.

## About Me

I am an aspiring Data Analyst building my skills in **SQL, Power BI, Excel, and Python**. I enjoy analysing data and using it to answer business questions.

- **LinkedIn:** [Connect with me](https://www.linkedin.com/in/rehan-ansari-0005753b0/)
- **GitHub:** [Visit my GitHub profile](https://github.com/rehanansari2517-qua)

---

If you have feedback or suggestions about this project, feel free to share them.
