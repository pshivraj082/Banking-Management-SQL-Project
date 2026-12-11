Banking Management & Financial Transaction Analysis using MySQL

The Banking Management System Database is designed to manage and analyze banking operations, including customer information, bank branches, accounts, financial transactions, loans, and loan repayments. It demonstrates essential database functionalities such as account management, transaction tracking, and loan analysis using MySQL.
This project provides practical experience in relational database design, data retrieval, and financial data analysis through SQL queries.

Project Overview

The Banking Management System consists of seven interrelated tables — customers, branches, account_type, accounts, transactions, loans, and loan_payments.
These tables collectively simulate banking operations, including customer registration, account creation, financial transactions, and loan management.
The database design emphasizes primary keys, foreign keys, referential integrity, and relationships between multiple tables.

Key Objectives

1. Customer Management
Store and maintain customer information, including names, dates of birth, cities, email addresses, gender, and registration dates.

2. Branch Management
Maintain bank branch details, including branch names, locations, and states.

3. Account Management
Manage customer bank accounts, account types, opening dates, account balances, and account statuses.

4. Transaction Management
Record financial transactions, including transaction types, amounts, dates, descriptions, and transaction statuses.

5. Loan Management
Maintain customer loan details, including loan types, loan amounts, interest rates, and loan statuses.

6. Loan Payment Tracking
Record loan repayment amounts, payment dates, and payment statuses.

7. Data Analysis & Reporting
Use SQL queries to analyze customer balances, transaction activities, loan records, branch performance, and repayment information.

Tools & Technologies Used
MySQL Community Server 8.0 – Database Management System
MySQL Workbench – Database design, administration, and query execution
SQL – Data definition, manipulation, retrieval, and analysis

Database Design
1. Customers Table
| Column | Data Type | Description |
|---|---|---|
| customer_id | INT | Primary Key – Unique customer identifier |
| customer_name | VARCHAR(100) | Customer's full name |
| date_of_birth | DATE | Customer's date of birth |
| city | VARCHAR(50) | Customer's city |
| email | VARCHAR(100) | Unique customer email address |
| gender | VARCHAR(10) | Customer's gender |
| registration_date | DATE | Customer registration date |

2. Branches Table
| Column | Data Type | Description |
|---|---|---|
| branch_id | INT | Primary Key – Unique branch identifier |
| branch_name | VARCHAR(100) | Name of the bank branch |
| city | VARCHAR(50) | Branch city |
| state | VARCHAR(50) | Branch state |

3. Account_Type Table
| Column | Data Type | Description |
|---|---|---|
| account_type_id | INT | Primary Key – Unique account type identifier |
| account_type | VARCHAR(50) | Type of bank account |
| minimum_balance | DECIMAL(12,2) | Minimum required account balance |

4. Accounts Table
| Column | Data Type | Description |
|---|---|---|
| account_id | INT | Primary Key – Unique account identifier |
| account_number | VARCHAR(20) | Unique bank account number |
| customer_id | INT | Foreign Key references customers(customer_id) |
| branch_id | INT | Foreign Key references branches(branch_id) |
| account_type_id | INT | Foreign Key references account_type(account_type_id) |
| opening_date | DATE | Account opening date |
| balance | DECIMAL(12,2) | Current recorded account balance |
| account_status | VARCHAR(20) | Account status |

5. Transactions Table
| Column | Data Type | Description |
|---|---|---|
| transaction_id | INT | Primary Key – Unique transaction identifier |
| account_id | INT | Foreign Key references accounts(account_id) |
| transaction_type | VARCHAR(30) | Type of financial transaction |
| amount | DECIMAL(12,2) | Transaction amount |
| transaction_date | DATETIME | Date and time of transaction |
| description | VARCHAR(200) | Transaction description |
| transaction_status | VARCHAR(20) | Transaction status |

6. Loans Table
| Column | Data Type | Description |
|---|---|---|
| loan_id | INT | Primary Key – Unique loan identifier |
| customer_id | INT | Foreign Key references customers(customer_id) |
| branch_id | INT | Foreign Key references branches(branch_id) |
| loan_type | VARCHAR(50) | Type of loan |
| loan_amount | DECIMAL(12,2) | Loan amount |
| interest_rate | DECIMAL(5,2) | Loan interest rate |
| loan_date | DATE | Loan issue date |
| loan_status | VARCHAR(50) | Current loan status |

7. Loan_Payments Table
| Column | Data Type | Description |
|---|---|---|
| payment_id | INT | Primary Key – Unique payment identifier |
| loan_id | INT | Foreign Key references loans(loan_id) |
| payment_amount | DECIMAL(12,2) | Loan repayment amount |
| payment_date | DATE | Date of loan payment |
| payment_status | VARCHAR(20) | Payment status |

SQL Concepts Used
The project includes 30 selected SQL queries .
The following SQL concepts are applied:
SELECT, WHERE, ORDER BY, LIMIT,filtering conditions
Aggregate Functions – COUNT(), SUM(), AVG(), MIN(), MAX()
GROUP BY and HAVING
INNER JOIN, LEFT JOIN, RIGHT JOIN, and SELF JOIN
Subqueries and correlated subqueries
CASE statements and conditional logic
Common Table Expressions (CTEs)
Window Functions – RANK(), DENSE_RANK(), ROW_NUMBER()
PARTITION BY and running totals

Project Results
The project contains 30 selected SQL queries with their corresponding outputs in the analysis_queries.sql file.
The queries cover different levels of SQL analysis, including:
Customer and account information retrieval
Branch-wise account and customer analysis
Transaction status analysis
Identification of customers without loans
Accounts without successful transactions
Customer-wise balance analysis
Loan and repayment analysis
Ranking and analytical calculations using window functions

Project Structure

Banking-Management-SQL-Project/
│
├── data/
│   └── banking_database.sql
│
├── queries/
│   └── analysis_queries.sql
│
├── docs/
│
└── README.md


Advantages
Organized relational database structure.
Demonstrates practical implementation of primary and foreign keys.
Provides experience working with multiple related tables.
Covers basic, intermediate, and advanced SQL concepts.
Helps develop analytical and problem-solving skills.

Limitations
The project is database-focused and does not include a graphical user interface.
It uses sample banking data rather than live banking records.
It does not implement real-time banking transactions.
Loan repayment analysis does not include a complete interest and amortization calculation.

Future Scope
Develop a web-based or GUI-based banking application.
Implement stored procedures and database triggers.
Introduce automated transaction processing.
Add more advanced loan repayment and interest calculations.
Develop dashboards using Power BI for financial data visualization.
Implement role-based access control for different banking users.

Conclusion
The Banking Management & Financial Transaction Analysis project demonstrates the practical application of MySQL in designing and managing a relational database.
It provides hands-on experience in handling customer records, bank accounts, financial transactions, and loan information while applying SQL concepts ranging from basic queries to advanced analytical techniques.
The project strengthens understanding of relational database management, SQL querying, and data analysis in a banking environment.