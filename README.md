<p align="center">
  <img src="./docs/banking_management.png" alt="Banking Management SQL Project" width="100%">
</p>

# Banking Management & Financial Transaction Analysis using MySQL

The Banking Management System Database is designed to manage and analyze banking operations, including customer information, bank branches, accounts, financial transactions, loans, and loan repayments. It demonstrates essential database functionalities such as account management, transaction tracking, and loan analysis using MySQL.

This project provides practical experience in relational database design, data retrieval, and financial data analysis through SQL queries.

## Project Overview

The Banking Management System consists of seven interrelated tables : customers, branches, account_type, accounts, transactions, loans, and loan_payments.
These tables collectively simulate banking operations, including customer registration, account creation, financial transactions, and loan management.
The database design emphasizes primary keys, foreign keys, referential integrity, and relationships between multiple tables.

## Key Objectives

### 1. Customer Management
Store and maintain customer information, including names, dates of birth, cities, email addresses, gender, and registration dates.

### 2. Branch Management
Maintain bank branch details, including branch names, locations, and states.

### 3. Account Management
Manage customer bank accounts, account types, opening dates, account balances, and account statuses.

### 4. Transaction Management
Record financial transactions, including transaction types, amounts, dates, descriptions, and transaction statuses.

### 5. Loan Management
Maintain customer loan details, including loan types, loan amounts, interest rates, and loan statuses.

### 6. Loan Payment Tracking
Record loan repayment amounts, payment dates, and payment statuses.

### 7. Data Analysis & Reporting
Use SQL queries to analyze customer balances, transaction activities, loan records, branch performance, and repayment information.

## Tools & Technologies Used

MySQL Community Server 8.0 – Database Management System

MySQL Workbench – Database design, administration, and query execution

SQL – Data definition, manipulation, retrieval, and analysis

## Database Design

The database consists of seven tables:

### 1. Customers Table
| Column | Data Type | Description |
|---|---|---|
| customer_id | INT | Primary Key – Unique customer identifier |
| customer_name | VARCHAR(100) | Customer's full name |
| date_of_birth | DATE | Customer's date of birth |
| city | VARCHAR(50) | Customer's city |
| email | VARCHAR(100) | Unique customer email address |
| gender | VARCHAR(10) | Customer's gender |
| registration_date | DATE | Customer registration date |

### 2. Branches Table
| Column | Data Type | Description |
|---|---|---|
| branch_id | INT | Primary Key – Unique branch identifier |
| branch_name | VARCHAR(100) | Name of the bank branch |
| city | VARCHAR(50) | Branch city |
| state | VARCHAR(50) | Branch state |

### 3. Account_Type Table
| Column | Data Type | Description |
|---|---|---|
| account_type_id | INT | Primary Key – Unique account type identifier |
| account_type | VARCHAR(50) | Type of bank account |
| minimum_balance | DECIMAL(12,2) | Minimum required account balance |

### 4. Accounts Table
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

### 5. Transactions Table
| Column | Data Type | Description |
|---|---|---|
| transaction_id | INT | Primary Key – Unique transaction identifier |
| account_id | INT | Foreign Key references accounts(account_id) |
| transaction_type | VARCHAR(30) | Type of financial transaction |
| amount | DECIMAL(12,2) | Transaction amount |
| transaction_date | DATETIME | Date and time of transaction |
| description | VARCHAR(200) | Transaction description |
| transaction_status | VARCHAR(20) | Transaction status |

### 6. Loans Table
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

### 7. Loan_Payments Table
| Column | Data Type | Description |
|---|---|---|
| payment_id | INT | Primary Key – Unique payment identifier |
| loan_id | INT | Foreign Key references loans(loan_id) |
| payment_amount | DECIMAL(12,2) | Loan repayment amount |
| payment_date | DATE | Date of loan payment |
| payment_status | VARCHAR(20) | Payment status |

## ER Diagram
<p align="center">
  <img src="./docs/er%20diagram.png" alt="Banking Database ER Diagram" width="100%">
</p>

## Project Results

[Banking Database SQL Script](./data/banking_database.sql)

## SQL Query Tasks

### Q1. Display only customer names and their cities.
Query:
mysql> select Customer_name,city from customers;

![Query 1 Output](./docs/query1.png)

### Q2. Find customers born after 1 January 2000.
Query:
mysql> select * from customers where date_of_birth > '2000-01-01';

![Query 2 Output](./docs/query2.png)

### Q3. Display customers whose names start with the letter 'A'.
Query:
mysql> select * from customers where customer_name like 'A%';

![Query 3 Output](./docs/query3.png)


### Q4. Find the total number of branches in each state.
Query:
mysql> select state,count(*) as total_branches from branches group by state;

![Query 4 Output](./docs/query4.png)


### Q5. Find the account type with the highest minimum balance.
Query:
mysql> select * from account_type where minimum_balance = (select max(minimum_balance) from account_type);

![Query 5 Output](./docs/query5.png)


### Q6. Find the maximum transaction amount for each transaction type. 
Query:
mysql> select transaction_type,max(amount) from transactions group by transaction_type;

![Query 6 Output](./docs/query6.png)


### Q7. Find the total loan amount issued.
Query:
mysql> select sum(loan_amount) as total_loan_amount from loans;

![Query 7 Output](./docs/query7.png)

### Q8. Find failed loan payments.
Query:
mysql> select * from loan_payments where payment_status='failed';

![Query 8 Output](./docs/query8.png)

### Q9. Display customer names along with their account numbers and balances.
Query:
mysql> select customer_name,account_id,balance from customers inner join accounts on customers.customer_id = accounts.customer_id;

![Query 9 Output](./docs/query9.png)


### Q10. Display customer names and account_type and their branch names.
Query:
mysql> select customer_name,account_type,branch_name from customers inner join accounts on customers.customer_id = accounts.customer_id inner join account_type on account_type.account_type_id = accounts.account_type_id inner join branches on accounts.branch_id = branches.branch_id;

![Query 10 Output](./docs/query10.png)


### Q11. Find the total balance held by each customer.
Query:
mysql> select accounts.customer_id,customer_name,sum(balance) as total_balance from customers inner join accounts on customers.customer_id = accounts.customer_id group by accounts.customer_id;

![Query 11 Output](./docs/query11.png)


### Q12. Find the number of accounts held by each customer.
Query:
mysql> select accounts.customer_id,customer_name,count(*) as total_accounts from customers inner join accounts on customers.customer_id = accounts.customer_id group by accounts.customer_id;

![Query 12 Output](./docs/query12.png)


### Q13. Find the total balance available in each branch.
Query:
mysql> select branch_name,sum(balance) as total_balance from branches inner join accounts on branches.branch_id = accounts.branch_id group by branch_name;

![Query 13 Output](./docs/query13.png)


### Q14. Find pairs of customers who belongs to the same city,avoid duplicates.
Query:
mysql> select c1.customer_name,c2.customer_name,c1.city from customers as c1 join customers as c2 on c1.city=c2.city where c1.customer_id < c2.customer_id;

![Query 14 Output](./docs/query14.png)


### Q15. Find the total successful transaction amount for each customer.
Query:
mysql> select customer_name,sum(amount) as total_successful_tansaction_amount from customers join accounts on customers.customer_id = accounts.customer_id join transactions on transactions.account_id = accounts.account_id where transaction_status = 'success' group by customer_name;

![Query 15 Output](./docs/query15.png)

### Q16. Find the account with the second-highest balance.
Query:
mysql> select * from accounts where balance = (select max(balance) from accounts where balance < ( select max(balance) from accounts));

![Query 16 Output](./docs/query16.png)

### Q17. Find the highest loan amount for each loan type.
Query:
mysql> select loan_type,max(loan_amount) as max_loan_type from loans group by loan_type;

![Query 17 Output](./docs/query17.png)

### Q18. Find branches whose total loan amount is greater than the average branch loan amount.
Query:
mysql> select branch_name,sum(loan_amount) as total_loan_amount from branches inner join loans on branches.branch_id = loans.branch_id group by branch_name having sum(loan_amount) > (select avg(loan_amount) from loans);

![Query 18 Output](./docs/query18.png)

### Q19. Classify accounts into three categories:
- High Balance: above ₹1,00,000
- Medium Balance: ₹50,000–₹1,00,000
- Low Balance: below ₹50,000
  
Query:
mysql> select
    -> case
    -> when balance > 100000 then 'HIGH BALANCE'
    -> when balance between 50000 and 100000 then 'MEDIUM BALANCE'
    -> when balance < 50000 then 'low BALANCE'
    -> end as balance_categories,
    -> count(*) as total_accounts
    -> from accounts
    -> group by
    -> balance_categories;

![Query 19 Output](./docs/query19.png)

### Q20. Display the total number of successful and failed transactions in separate columns.
Query:
mysql> select
    -> case
    -> when transaction_status = 'success' then 'SUCCESSFUL TRANSACTION'
    -> when transaction_status != 'success' then 'FAILED TRANSACTION'
    -> end as transaction_categories,
    -> count(*) as total_transactions
    -> from transactions
    -> group by
    -> transaction_categories;

  ![Query 20 Output](./docs/query20.png)


### Q21. Display each loan type with the number of active and closed loans in separate columns.
Query:
mysql> select
    -> loan_type,
    -> sum(case when loan_status = 'Active' then 1 else 0 end) as active_loans,
    -> sum(case when loan_status = 'Closed' then 1 else 0 end) as closed_loans
    -> from loans
    -> group by
    -> loan_type;

![Query 21 Output](./docs/query21.png)


### Q22. Calculate the percentage of successful transactions out of all transactions.
Query:
mysql> select
    -> (((select count(*) from transactions where transaction_status = 'success')/(select count(*) from transactions))*100)
    -> as percentage_of_successful_transactions;

![Query 22 Output](./docs/query22.png)

### Q23. Rank all accounts based on their balances, highest first.
Query:
mysql> select account_id,account_number,balance,rank() over (order by balance desc) as account_rank from accounts;

![Query 23 Output](./docs/query23.png)


### Q24. Rank customers based on their total account balances.
Query:
mysql> select customer_id,sum(balance) as total_balance,rank() over(order by sum(balance) desc) as customer_rank from accounts group by customer_id;

![Query 24 Output](./docs/query24.png)

### Q25. Find the top two highest-paid loans in each loan type.
Query:
mysql> select * from (select loan_id,customer_id,loan_type,loan_amount,dense_rank() over (partition by loan_type order by loan_amount desc) as loan_rank from loans) as ranked_loans where loan_rank <= 2;

![Query 25 Output](./docs/query25.png)

### Q26. Find the highest transaction amount for each account using PARTITION BY.
Query:
mysql> select transaction_id,account_id,amount,max(amount) over (partition by account_id) as highest_transaction_amount from transactions;

![Query 26 Output](./docs/query26.png)

### Q27. Calculate a running total of transaction amounts ordered by transaction date.
Query:
mysql> select transaction_id,account_id,transaction_date,amount,sum(amount) over (order by transaction_date) as running_total from transactions;

![Query 27 Output](./docs/query27.png)


### Q28. Display each loan payment along with the previous payment amount.
Query:
mysql> select payment_id,loan_id,payment_date,payment_amount,lag(payment_amount) over (order by payment_date) AS previous_payment_amount from loan_payments;

![Query 28 Output](./docs/query28.png)


### Q29. Find the top three customers based on their total loan amounts.
Query:
mysql> select customer_id,sum(loan_amount) as total_loan_amount from loans group by customer_id order by total_loan_amount desc limit 3;

![Query 29 Output](./docs/query29.png)

### Q30. Using a CTE, calculate the total balance held by each customer and display customers whose total balance exceeds ₹1,00,000.
Query:
mysql> with customer_balance as (select customer_id,sum(balance) as total_balance from accounts group by customer_id) select customer_id,total_balance from customer_balance where total_balance > 100000;

![Query 30 Output](./docs/query30.png)

## Advantages
- ➤ Organized relational database structure.
- ➤ Demonstrates practical implementation of primary and foreign keys.
- ➤ Provides experience working with multiple related tables.
- ➤ Covers basic, intermediate, and advanced SQL concepts.
- ➤ Helps develop analytical and problem-solving skills.

## Limitations
- ➤ The project is database-focused and does not include a graphical user interface.
- ➤ It uses sample banking data rather than live banking records.
- ➤ It does not implement real-time banking transactions.
- ➤ Loan repayment analysis does not include a complete interest and amortization calculation.

## Future Scope
- ➤ Develop a web-based or GUI-based banking application.
- ➤ Implement stored procedures and database triggers.
- ➤ Introduce automated transaction processing.
- ➤ Add more advanced loan repayment and interest calculations.
- ➤ Develop dashboards using Power BI for financial data visualization.
- ➤ Implement role-based access control for different banking users.

## Conclusion
- ➤ The Banking Management & Financial Transaction Analysis project demonstrates the practical application of MySQL in designing and managing a relational database.
- ➤ It provides hands-on experience in handling customer records, bank accounts, financial transactions, and loan information while applying SQL concepts ranging from basic queries to advanced analytical techniques.
- ➤ The project strengthens understanding of relational database management, SQL querying, and data analysis in a banking environment.
