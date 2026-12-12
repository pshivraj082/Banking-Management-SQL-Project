-- PROJECT: Banking Management & Financial Analysis
-- DATABASE: banking_project
-- TOOL: MySQL 8.0
-- PROJECT BY: Shivraj Patil
-- =====================================================

USE banking_project;

select * from customers;
select * from branches;
select * from account_type;
select * from accounts;
select * from transactions;
select * from loans;
select * from loan_payments;

-- Q1. Display only customer names and their cities.
Query:
mysql> select Customer_name,city from customers;
+----------------+------------+
| Customer_name  | city       |
+----------------+------------+
| Aarav Sharma   | Pune       |
| Priya Patel    | Mumbai     |
| Rahul Verma    | Delhi      |
| Sneha Deshmukh | Pune       |
| Rohan Mehta    | Ahmedabad  |
| Ananya Joshi   | Nagpur     |
| Vikram Singh   | Jaipur     |
| Neha Kulkarni  | Pune       |
| Amit Shah      | Surat      |
| Kavya Iyer     | Chennai    |
| Siddharth Rao  | Bangalore  |
| Pooja Nair     | Kochi      |
| Karan Malhotra | Delhi      |
| Meera Chavan   | Nashik     |
| Arjun Reddy    | Hyderabad  |
| Isha Gupta     | Mumbai     |
| Nikhil Pawar   | Pune       |
| Riya Banerjee  | Kolkata    |
| Aditya Desai   | Vadodara   |
| Simran Kaur    | Chandigarh |
+----------------+------------+
20 rows in set (0.00 sec)

-- Q2. Find customers born after 1 January 2000.
Query:
mysql> select * from customers where date_of_birth > '2000-01-01';
+-------------+---------------+---------------+--------+------------------------+--------+-------------------+
| customer_id | customer_name | date_of_birth | city   | email                  | gender | registration_date |
+-------------+---------------+---------------+--------+------------------------+--------+-------------------+
|           6 | Ananya Joshi  | 2000-01-25    | Nagpur | ananya.joshi@gmail.com | Female | 2023-05-17        |
|          16 | Isha Gupta    | 2001-07-13    | Mumbai | isha.gupta@gmail.com   | Female | 2023-10-05        |
+-------------+---------------+---------------+--------+------------------------+--------+-------------------+
2 rows in set (0.00 sec)

-- Q3. Display customers whose names start with the letter 'A'.
Query:
mysql> select * from customers where customer_name like 'A%';
+-------------+---------------+---------------+-----------+------------------------+--------+-------------------+
| customer_id | customer_name | date_of_birth | city      | email                  | gender | registration_date |
+-------------+---------------+---------------+-----------+------------------------+--------+-------------------+
|           1 | Aarav Sharma  | 1995-04-12    | Pune      | aarav.sharma@gmail.com | Male   | 2023-01-15        |
|           6 | Ananya Joshi  | 2000-01-25    | Nagpur    | ananya.joshi@gmail.com | Female | 2023-05-17        |
|           9 | Amit Shah     | 1992-09-17    | Surat     | amit.shah@gmail.com    | Male   | 2023-07-08        |
|          15 | Arjun Reddy   | 1989-04-29    | Hyderabad | arjun.reddy@gmail.com  | Male   | 2021-08-16        |
|          19 | Aditya Desai  | 1986-08-08    | Vadodara  | aditya.desai@gmail.com | Male   | 2021-12-09        |
+-------------+---------------+---------------+-----------+------------------------+--------+-------------------+
5 rows in set (0.01 sec)

-- Q4. Find the total number of branches in each state.
Query:
mysql> select state,count(*) as total_branches from branches group by state;
+-------------+----------------+
| state       | total_branches |
+-------------+----------------+
| Maharashtra |              2 |
| Delhi       |              1 |
| Gujarat     |              1 |
| Rajasthan   |              1 |
| Tamil Nadu  |              1 |
| Karnataka   |              1 |
| Telangana   |              1 |
| West Bengal |              1 |
| Kerala      |              1 |
+-------------+----------------+
9 rows in set (0.02 sec)

-- Q5. Find the account type with the highest minimum balance.
Query:
mysql> select * from account_type where minimum_balance = (select max(minimum_balance) from account_type);
+-----------------+-----------------------+-----------------+
| account_type_id | account_type          | minimum_balance |
+-----------------+-----------------------+-----------------+
|               4 | Fixed Deposit Account |        10000.00 |
+-----------------+-----------------------+-----------------+
1 row in set (0.01 sec)

-- Q6. Find the maximum transaction amount for each transaction type. 
Query:
mysql> select transaction_type,max(amount) from transactions group by transaction_type;
+------------------+-------------+
| transaction_type | max(amount) |
+------------------+-------------+
| Deposit          |    75000.00 |
| Withdrawal       |    15000.00 |
| Transfer         |    12000.00 |
+------------------+-------------+
3 rows in set (0.00 sec)

-- Q7. Find the total loan amount issued.
Query:
mysql> select sum(loan_amount) as total_loan_amount from loans;
+-------------------+
| total_loan_amount |
+-------------------+
|       34030000.00 |
+-------------------+
1 row in set (0.00 sec)

-- Q8. Find failed loan payments.
Query:
mysql> select * from loan_payments where payment_status='failed';
+------------+---------+----------------+--------------+----------------+
| payment_id | loan_id | payment_amount | payment_date | payment_status |
+------------+---------+----------------+--------------+----------------+
|          7 |       3 |       12000.00 | 2024-03-15   | Failed         |
|         14 |       7 |        9000.00 | 2024-02-10   | Failed         |
|         25 |      12 |       14000.00 | 2024-03-10   | Failed         |
|         34 |      17 |        8500.00 | 2024-02-10   | Failed         |
+------------+---------+----------------+--------------+----------------+
4 rows in set (0.00 sec)

-- Q9. Display customer names along with their account numbers and balances.
Query:
mysql> select customer_name,account_id,balance from customers inner join accounts on customers.customer_id = accounts.customer_id;
+----------------+------------+-----------+
| customer_name  | account_id | balance   |
+----------------+------------+-----------+
| Aarav Sharma   |          1 |  45000.00 |
| Aarav Sharma   |         21 | 250000.00 |
| Priya Patel    |          2 |  78500.50 |
| Priya Patel    |         22 |  15000.00 |
| Rahul Verma    |          3 | 250000.00 |
| Sneha Deshmukh |          4 |  12500.75 |
| Rohan Mehta    |          5 | 350000.00 |
| Rohan Mehta    |         23 |  45000.00 |
| Ananya Joshi   |          6 |   5000.00 |
| Vikram Singh   |          7 |  92000.00 |
| Neha Kulkarni  |          8 |  18500.00 |
| Neha Kulkarni  |         24 | 310000.00 |
| Amit Shah      |          9 | 175000.00 |
| Kavya Iyer     |         10 |  67000.00 |
| Siddharth Rao  |         11 | 425000.00 |
| Siddharth Rao  |         25 |  72000.00 |
| Pooja Nair     |         12 |  32000.00 |
| Karan Malhotra |         13 |  56000.00 |
| Karan Malhotra |         26 | 195000.00 |
| Meera Chavan   |         14 |   8000.00 |
| Arjun Reddy    |         15 | 520000.00 |
| Arjun Reddy    |         27 |  38000.00 |
| Isha Gupta     |         16 |  23000.00 |
| Nikhil Pawar   |         17 | 145000.00 |
| Nikhil Pawar   |         28 |   9500.00 |
| Riya Banerjee  |         18 |  12000.00 |
| Aditya Desai   |         19 | 600000.00 |
| Aditya Desai   |         29 | 110000.00 |
| Simran Kaur    |         20 |  89000.00 |
| Simran Kaur    |         30 | 275000.00 |
+----------------+------------+-----------+
30 rows in set (0.02 sec)

-- Q10. Display customer names and account_type and their branch names.
Query:
mysql> select customer_name,account_type,branch_name from customers inner join accounts on customers.customer_id = accounts.customer_id inner join account_type on account_type.account_type_id = accounts.account_type_id inner join branches on accounts.branch_id = branches.branch_id;
+----------------+-----------------------+------------------------+
| customer_name  | account_type          | branch_name            |
+----------------+-----------------------+------------------------+
| Aarav Sharma   | Savings Account       | Shivaji Nagar Branch   |
| Priya Patel    | Savings Account       | Andheri Branch         |
| Sneha Deshmukh | Savings Account       | Shivaji Nagar Branch   |
| Vikram Singh   | Savings Account       | MI Road Branch         |
| Neha Kulkarni  | Savings Account       | Shivaji Nagar Branch   |
| Kavya Iyer     | Savings Account       | T Nagar Branch         |
| Pooja Nair     | Savings Account       | Marine Drive Branch    |
| Karan Malhotra | Savings Account       | Connaught Place Branch |
| Isha Gupta     | Savings Account       | Andheri Branch         |
| Nikhil Pawar   | Savings Account       | Shivaji Nagar Branch   |
| Simran Kaur    | Savings Account       | Marine Drive Branch    |
| Rohan Mehta    | Savings Account       | Satellite Branch       |
| Siddharth Rao  | Savings Account       | Koramangala Branch     |
| Arjun Reddy    | Savings Account       | Banjara Hills Branch   |
| Aditya Desai   | Savings Account       | Satellite Branch       |
| Rahul Verma    | Current Account       | Connaught Place Branch |
| Rohan Mehta    | Current Account       | Satellite Branch       |
| Amit Shah      | Current Account       | Satellite Branch       |
| Siddharth Rao  | Current Account       | Koramangala Branch     |
| Arjun Reddy    | Current Account       | Banjara Hills Branch   |
| Neha Kulkarni  | Current Account       | Shivaji Nagar Branch   |
| Karan Malhotra | Current Account       | Connaught Place Branch |
| Simran Kaur    | Current Account       | Marine Drive Branch    |
| Ananya Joshi   | Salary Account        | MI Road Branch         |
| Meera Chavan   | Salary Account        | Shivaji Nagar Branch   |
| Riya Banerjee  | Salary Account        | Park Street Branch     |
| Priya Patel    | Salary Account        | Andheri Branch         |
| Nikhil Pawar   | Salary Account        | Shivaji Nagar Branch   |
| Aditya Desai   | Fixed Deposit Account | Satellite Branch       |
| Aarav Sharma   | Fixed Deposit Account | Shivaji Nagar Branch   |
+----------------+-----------------------+------------------------+
30 rows in set (0.00 sec)

-- Q11. Find the total balance held by each customer.
Query:
mysql> select accounts.customer_id,customer_name,sum(balance) as total_balance from customers inner join accounts on customers.customer_id = accounts.customer_id group by accounts.customer_id;
+-------------+----------------+---------------+
| customer_id | customer_name  | total_balance |
+-------------+----------------+---------------+
|           1 | Aarav Sharma   |     295000.00 |
|           2 | Priya Patel    |      93500.50 |
|           3 | Rahul Verma    |     250000.00 |
|           4 | Sneha Deshmukh |      12500.75 |
|           5 | Rohan Mehta    |     395000.00 |
|           6 | Ananya Joshi   |       5000.00 |
|           7 | Vikram Singh   |      92000.00 |
|           8 | Neha Kulkarni  |     328500.00 |
|           9 | Amit Shah      |     175000.00 |
|          10 | Kavya Iyer     |      67000.00 |
|          11 | Siddharth Rao  |     497000.00 |
|          12 | Pooja Nair     |      32000.00 |
|          13 | Karan Malhotra |     251000.00 |
|          14 | Meera Chavan   |       8000.00 |
|          15 | Arjun Reddy    |     558000.00 |
|          16 | Isha Gupta     |      23000.00 |
|          17 | Nikhil Pawar   |     154500.00 |
|          18 | Riya Banerjee  |      12000.00 |
|          19 | Aditya Desai   |     710000.00 |
|          20 | Simran Kaur    |     364000.00 |
+-------------+----------------+---------------+
20 rows in set (0.01 sec)

-- Q12. Find the number of accounts held by each customer.
Query:
mysql> select accounts.customer_id,customer_name,count(*) as total_accounts from customers inner join accounts on customers.customer_id = accounts.customer_id group by accounts.customer_id;
+-------------+----------------+----------------+
| customer_id | customer_name  | total_accounts |
+-------------+----------------+----------------+
|           1 | Aarav Sharma   |              2 |
|           2 | Priya Patel    |              2 |
|           3 | Rahul Verma    |              1 |
|           4 | Sneha Deshmukh |              1 |
|           5 | Rohan Mehta    |              2 |
|           6 | Ananya Joshi   |              1 |
|           7 | Vikram Singh   |              1 |
|           8 | Neha Kulkarni  |              2 |
|           9 | Amit Shah      |              1 |
|          10 | Kavya Iyer     |              1 |
|          11 | Siddharth Rao  |              2 |
|          12 | Pooja Nair     |              1 |
|          13 | Karan Malhotra |              2 |
|          14 | Meera Chavan   |              1 |
|          15 | Arjun Reddy    |              2 |
|          16 | Isha Gupta     |              1 |
|          17 | Nikhil Pawar   |              2 |
|          18 | Riya Banerjee  |              1 |
|          19 | Aditya Desai   |              2 |
|          20 | Simran Kaur    |              2 |
+-------------+----------------+----------------+
20 rows in set (0.00 sec)

-- Q13. Find the total balance available in each branch.
Query:
mysql> select branch_name,sum(balance) as total_balance from branches inner join accounts on branches.branch_id = accounts.branch_id group by branch_name;
+------------------------+---------------+
| branch_name            | total_balance |
+------------------------+---------------+
| Shivaji Nagar Branch   |     798500.75 |
| Andheri Branch         |     116500.50 |
| Connaught Place Branch |     501000.00 |
| Satellite Branch       |    1280000.00 |
| MI Road Branch         |      97000.00 |
| T Nagar Branch         |      67000.00 |
| Koramangala Branch     |     497000.00 |
| Banjara Hills Branch   |     558000.00 |
| Park Street Branch     |      12000.00 |
| Marine Drive Branch    |     396000.00 |
+------------------------+---------------+
10 rows in set (0.00 sec)

-- Q14. Find pairs of customers who belongs to the same city,avoid duplicates.
Query:
mysql> select c1.customer_name,c2.customer_name,c1.city from customers as c1 join customers as c2 on c1.city=c2.city where c1.customer_id < c2.customer_id;
+----------------+----------------+--------+
| customer_name  | customer_name  | city   |
+----------------+----------------+--------+
| Aarav Sharma   | Sneha Deshmukh | Pune   |
| Aarav Sharma   | Neha Kulkarni  | Pune   |
| Aarav Sharma   | Nikhil Pawar   | Pune   |
| Priya Patel    | Isha Gupta     | Mumbai |
| Rahul Verma    | Karan Malhotra | Delhi  |
| Sneha Deshmukh | Neha Kulkarni  | Pune   |
| Sneha Deshmukh | Nikhil Pawar   | Pune   |
| Neha Kulkarni  | Nikhil Pawar   | Pune   |
+----------------+----------------+--------+
8 rows in set (0.05 sec)

-- Q15. Find the total successful transaction amount for each customer.
Query:
mysql> select customer_name,sum(amount) as total_successful_tansaction_amount from customers join accounts on customers.customer_id = accounts.customer_id join transactions on transactions.account_id = accounts.account_id where transaction_status = 'success' group by customer_name;
+----------------+------------------------------------+
| customer_name  | total_successful_tansaction_amount |
+----------------+------------------------------------+
| Aarav Sharma   |                           52000.00 |
| Priya Patel    |                           13000.00 |
| Rahul Verma    |                           34000.00 |
| Sneha Deshmukh |                           10000.00 |
| Rohan Mehta    |                           75000.00 |
| Ananya Joshi   |                            8000.00 |
| Vikram Singh   |                           23500.00 |
| Neha Kulkarni  |                           51000.00 |
| Amit Shah      |                           32000.00 |
| Kavya Iyer     |                           11000.00 |
| Siddharth Rao  |                           75000.00 |
| Pooja Nair     |                           10500.00 |
| Karan Malhotra |                           40500.00 |
| Meera Chavan   |                           14000.00 |
| Arjun Reddy    |                           27000.00 |
| Isha Gupta     |                           34000.00 |
| Nikhil Pawar   |                           14500.00 |
| Aditya Desai   |                          170000.00 |
| Simran Kaur    |                           18500.00 |
| Riya Banerjee  |                            4000.00 |
+----------------+------------------------------------+
20 rows in set (0.06 sec)

-- Q16. Find the account with the second-highest balance.
Query:
mysql> select * from accounts where balance = (select max(balance) from accounts where balance < ( select max(balance) from accounts));
+------------+----------------+-------------+-----------+-----------------+--------------+-----------+----------------+
| account_id | account_number | customer_id | branch_id | account_type_id | opening_date | balance   | account_status |
+------------+----------------+-------------+-----------+-----------------+--------------+-----------+----------------+
|         15 | ACC100015      |          15 |         8 |               2 | 2021-09-01   | 520000.00 | Active         |
+------------+----------------+-------------+-----------+-----------------+--------------+-----------+----------------+
1 row in set (0.03 sec)

-- Q17. Find the highest loan amount for each loan type.
Query:
mysql> select loan_type,max(loan_amount) as max_loan_type from loans group by loan_type;
+----------------+---------------+
| loan_type      | max_loan_type |
+----------------+---------------+
| Home Loan      |    5500000.00 |
| Personal Loan  |     300000.00 |
| Car Loan       |    1100000.00 |
| Education Loan |     600000.00 |
| Business Loan  |    4000000.00 |
+----------------+---------------+
5 rows in set (0.00 sec)

-- Q18. Find branches whose total loan amount is greater than the average branch loan amount.
Query:
mysql> select branch_name,sum(loan_amount) as total_loan_amount from branches inner join loans on branches.branch_id = loans.branch_id group by branch_name having sum(loan_amount) > (select avg(loan_amount) from loans);
+----------------------+-------------------+
| branch_name          | total_loan_amount |
+----------------------+-------------------+
| Shivaji Nagar Branch |        8250000.00 |
| Satellite Branch     |        8300000.00 |
| MI Road Branch       |        4650000.00 |
| Koramangala Branch   |        5500000.00 |
| Banjara Hills Branch |        3200000.00 |
+----------------------+-------------------+
5 rows in set (0.00 sec)

-- Q19. Classify accounts into three categories:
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
+--------------------+----------------+
| balance_categories | total_accounts |
+--------------------+----------------+
| low BALANCE        |             12 |
| MEDIUM BALANCE     |              6 |
| HIGH BALANCE       |             12 |
+--------------------+----------------+
3 rows in set (0.04 sec)

-- Q20. Display the total number of successful and failed transactions in separate columns.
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
+------------------------+--------------------+
| transaction_categories | total_transactions |
+------------------------+--------------------+
| SUCCESSFUL TRANSACTION |                 48 |
| FAILED TRANSACTION     |                  2 |
+------------------------+--------------------+
2 rows in set (0.02 sec)

-- Q21. Display each loan type with the number of active and closed loans in separate columns.
Query:
mysql> select
    -> loan_type,
    -> sum(case when loan_status = 'Active' then 1 else 0 end) as active_loans,
    -> sum(case when loan_status = 'Closed' then 1 else 0 end) as closed_loans
    -> from loans
    -> group by
    -> loan_type;
+----------------+--------------+--------------+
| loan_type      | active_loans | closed_loans |
+----------------+--------------+--------------+
| Home Loan      |            3 |            1 |
| Personal Loan  |            4 |            1 |
| Car Loan       |            2 |            2 |
| Education Loan |            3 |            0 |
| Business Loan  |            4 |            0 |
+----------------+--------------+--------------+
5 rows in set (0.04 sec)

-- Q22. Calculate the percentage of successful transactions out of all transactions.
Query:
mysql> select
    -> (((select count(*) from transactions where transaction_status = 'success')/(select count(*) from transactions))*100)
    -> as percentage_of_successful_transactions;
+---------------------------------------+
| percentage_of_successful_transactions |
+---------------------------------------+
|                               96.0000 |
+---------------------------------------+
1 row in set (0.08 sec)

-- Q23. Rank all accounts based on their balances, highest first.
Query:
mysql> select account_id,account_number,balance,rank() over (order by balance desc) as account_rank from accounts;
+------------+----------------+-----------+--------------+
| account_id | account_number | balance   | account_rank |
+------------+----------------+-----------+--------------+
|         19 | ACC100019      | 600000.00 |            1 |
|         15 | ACC100015      | 520000.00 |            2 |
|         11 | ACC100011      | 425000.00 |            3 |
|          5 | ACC100005      | 350000.00 |            4 |
|         24 | ACC100024      | 310000.00 |            5 |
|         30 | ACC100030      | 275000.00 |            6 |
|          3 | ACC100003      | 250000.00 |            7 |
|         21 | ACC100021      | 250000.00 |            7 |
|         26 | ACC100026      | 195000.00 |            9 |
|          9 | ACC100009      | 175000.00 |           10 |
|         17 | ACC100017      | 145000.00 |           11 |
|         29 | ACC100029      | 110000.00 |           12 |
|          7 | ACC100007      |  92000.00 |           13 |
|         20 | ACC100020      |  89000.00 |           14 |
|          2 | ACC100002      |  78500.50 |           15 |
|         25 | ACC100025      |  72000.00 |           16 |
|         10 | ACC100010      |  67000.00 |           17 |
|         13 | ACC100013      |  56000.00 |           18 |
|          1 | ACC100001      |  45000.00 |           19 |
|         23 | ACC100023      |  45000.00 |           19 |
|         27 | ACC100027      |  38000.00 |           21 |
|         12 | ACC100012      |  32000.00 |           22 |
|         16 | ACC100016      |  23000.00 |           23 |
|          8 | ACC100008      |  18500.00 |           24 |
|         22 | ACC100022      |  15000.00 |           25 |
|          4 | ACC100004      |  12500.75 |           26 |
|         18 | ACC100018      |  12000.00 |           27 |
|         28 | ACC100028      |   9500.00 |           28 |
|         14 | ACC100014      |   8000.00 |           29 |
|          6 | ACC100006      |   5000.00 |           30 |
+------------+----------------+-----------+--------------+
30 rows in set (0.02 sec)

-- Q24. Rank customers based on their total account balances.
Query:
mysql> select customer_id,sum(balance) as total_balance,rank() over(order by sum(balance) desc) as customer_rank from accounts group by customer_id;
+-------------+---------------+---------------+
| customer_id | total_balance | customer_rank |
+-------------+---------------+---------------+
|          19 |     710000.00 |             1 |
|          15 |     558000.00 |             2 |
|          11 |     497000.00 |             3 |
|           5 |     395000.00 |             4 |
|          20 |     364000.00 |             5 |
|           8 |     328500.00 |             6 |
|           1 |     295000.00 |             7 |
|          13 |     251000.00 |             8 |
|           3 |     250000.00 |             9 |
|           9 |     175000.00 |            10 |
|          17 |     154500.00 |            11 |
|           2 |      93500.50 |            12 |
|           7 |      92000.00 |            13 |
|          10 |      67000.00 |            14 |
|          12 |      32000.00 |            15 |
|          16 |      23000.00 |            16 |
|           4 |      12500.75 |            17 |
|          18 |      12000.00 |            18 |
|          14 |       8000.00 |            19 |
|           6 |       5000.00 |            20 |
+-------------+---------------+---------------+
20 rows in set (0.01 sec)

-- Q25. Find the top two highest-paid loans in each loan type.
Query:
mysql> select * from (select loan_id,customer_id,loan_type,loan_amount,dense_rank() over (partition by loan_type order by loan_amount desc) as loan_rank from loans) as ranked_loans where loan_rank <= 2;
+---------+-------------+----------------+-------------+-----------+
| loan_id | customer_id | loan_type      | loan_amount | loan_rank |
+---------+-------------+----------------+-------------+-----------+
|      19 |          19 | Business Loan  |  4000000.00 |         1 |
|      15 |          15 | Business Loan  |  3200000.00 |         2 |
|      18 |          18 | Car Loan       |  1100000.00 |         1 |
|       8 |           8 | Car Loan       |   950000.00 |         2 |
|       4 |           4 | Education Loan |   600000.00 |         1 |
|      10 |          10 | Education Loan |   500000.00 |         2 |
|      11 |          11 | Home Loan      |  5500000.00 |         1 |
|       7 |           7 | Home Loan      |  4500000.00 |         2 |
|       2 |           2 | Personal Loan  |   300000.00 |         1 |
|      12 |          12 | Personal Loan  |   250000.00 |         2 |
+---------+-------------+----------------+-------------+-----------+
10 rows in set (0.02 sec)

-- Q26. Find the highest transaction amount for each account using PARTITION BY.
Query:
mysql> select transaction_id,account_id,amount,max(amount) over (partition by account_id) as highest_transaction_amount from transactions;
+----------------+------------+----------+----------------------------+
| transaction_id | account_id | amount   | highest_transaction_amount |
+----------------+------------+----------+----------------------------+
|              1 |          1 | 10000.00 |                   12000.00 |
|             31 |          1 | 12000.00 |                   12000.00 |
|              2 |          2 |  5000.00 |                    5000.00 |
|             32 |          2 |  4500.00 |                    5000.00 |
|              3 |          3 | 25000.00 |                   25000.00 |
|             33 |          3 |  9000.00 |                   25000.00 |
|              4 |          4 |  3000.00 |                    7000.00 |
|             34 |          4 |  7000.00 |                    7000.00 |
|              5 |          5 | 50000.00 |                   50000.00 |
|             35 |          5 | 15000.00 |                   50000.00 |
|              6 |          6 |  2000.00 |                    6000.00 |
|             36 |          6 |  6000.00 |                    6000.00 |
|              7 |          7 | 15000.00 |                   15000.00 |
|             37 |          7 |  8500.00 |                   15000.00 |
|              8 |          8 |  3500.00 |                    3500.00 |
|             38 |          8 |  2500.00 |                    3500.00 |
|              9 |          9 | 12000.00 |                   20000.00 |
|             39 |          9 | 20000.00 |                   20000.00 |
|             10 |         10 |  8000.00 |                    8000.00 |
|             40 |         10 |  3000.00 |                    8000.00 |
|             11 |         11 | 40000.00 |                   40000.00 |
|             41 |         11 | 28000.00 |                   40000.00 |
|             12 |         12 |  6000.00 |                    6000.00 |
|             42 |         12 |  4500.00 |                    6000.00 |
|             13 |         13 |  7500.00 |                   11000.00 |
|             43 |         13 | 11000.00 |                   11000.00 |
|             14 |         14 |  5000.00 |                    9000.00 |
|             44 |         14 |  9000.00 |                    9000.00 |
|             15 |         15 | 10000.00 |                   12000.00 |
|             45 |         15 | 12000.00 |                   12000.00 |
|             16 |         16 | 18000.00 |                   18000.00 |
|             46 |         16 | 16000.00 |                   18000.00 |
|             17 |         17 |  9000.00 |                    9000.00 |
|             47 |         17 |  5500.00 |                    9000.00 |
|             18 |         18 |  2500.00 |                    4000.00 |
|             48 |         18 |  4000.00 |                    4000.00 |
|             19 |         19 | 60000.00 |                   75000.00 |
|             49 |         19 | 75000.00 |                   75000.00 |
|             20 |         20 |  4000.00 |                    6500.00 |
|             50 |         20 |  6500.00 |                    6500.00 |
|             21 |         21 | 30000.00 |                   30000.00 |
|             22 |         22 |  3500.00 |                    3500.00 |
|             23 |         23 | 10000.00 |                   10000.00 |
|             24 |         24 | 45000.00 |                   45000.00 |
|             25 |         25 |  7000.00 |                    7000.00 |
|             26 |         26 | 22000.00 |                   22000.00 |
|             27 |         27 |  5000.00 |                    5000.00 |
|             28 |         28 |  1500.00 |                    1500.00 |
|             29 |         29 | 35000.00 |                   35000.00 |
|             30 |         30 |  8000.00 |                    8000.00 |
+----------------+------------+----------+----------------------------+
50 rows in set (0.01 sec)

-- Q27. Calculate a running total of transaction amounts ordered by transaction date.
Query:
mysql> select transaction_id,account_id,transaction_date,amount,sum(amount) over (order by transaction_date) as running_total from transactions;
+----------------+------------+---------------------+----------+---------------+
| transaction_id | account_id | transaction_date    | amount   | running_total |
+----------------+------------+---------------------+----------+---------------+
|              1 |          1 | 2024-01-05 10:30:00 | 10000.00 |      10000.00 |
|              2 |          2 | 2024-01-06 11:15:00 |  5000.00 |      15000.00 |
|              3 |          3 | 2024-01-08 09:45:00 | 25000.00 |      40000.00 |
|              4 |          4 | 2024-01-10 14:20:00 |  3000.00 |      43000.00 |
|              5 |          5 | 2024-01-12 12:00:00 | 50000.00 |      93000.00 |
|              6 |          6 | 2024-01-15 16:30:00 |  2000.00 |      95000.00 |
|              7 |          7 | 2024-01-18 10:10:00 | 15000.00 |     110000.00 |
|              8 |          8 | 2024-01-20 13:45:00 |  3500.00 |     113500.00 |
|              9 |          9 | 2024-01-22 15:30:00 | 12000.00 |     125500.00 |
|             10 |         10 | 2024-01-25 09:20:00 |  8000.00 |     133500.00 |
|             11 |         11 | 2024-02-02 10:00:00 | 40000.00 |     173500.00 |
|             12 |         12 | 2024-02-04 12:30:00 |  6000.00 |     179500.00 |
|             13 |         13 | 2024-02-06 14:15:00 |  7500.00 |     187000.00 |
|             14 |         14 | 2024-02-08 11:45:00 |  5000.00 |     192000.00 |
|             15 |         15 | 2024-02-10 16:00:00 | 10000.00 |     202000.00 |
|             16 |         16 | 2024-02-12 09:30:00 | 18000.00 |     220000.00 |
|             17 |         17 | 2024-02-15 13:20:00 |  9000.00 |     229000.00 |
|             18 |         18 | 2024-02-18 10:45:00 |  2500.00 |     231500.00 |
|             19 |         19 | 2024-02-20 15:10:00 | 60000.00 |     291500.00 |
|             20 |         20 | 2024-02-25 12:00:00 |  4000.00 |     295500.00 |
|             21 |         21 | 2024-03-01 09:15:00 | 30000.00 |     325500.00 |
|             22 |         22 | 2024-03-03 11:30:00 |  3500.00 |     329000.00 |
|             23 |         23 | 2024-03-05 14:00:00 | 10000.00 |     339000.00 |
|             24 |         24 | 2024-03-07 10:20:00 | 45000.00 |     384000.00 |
|             25 |         25 | 2024-03-09 16:45:00 |  7000.00 |     391000.00 |
|             26 |         26 | 2024-03-12 09:50:00 | 22000.00 |     413000.00 |
|             27 |         27 | 2024-03-15 13:10:00 |  5000.00 |     418000.00 |
|             28 |         28 | 2024-03-18 12:40:00 |  1500.00 |     419500.00 |
|             29 |         29 | 2024-03-21 15:30:00 | 35000.00 |     454500.00 |
|             30 |         30 | 2024-03-25 11:20:00 |  8000.00 |     462500.00 |
|             31 |          1 | 2024-04-02 10:30:00 | 12000.00 |     474500.00 |
|             32 |          2 | 2024-04-04 12:15:00 |  4500.00 |     479000.00 |
|             33 |          3 | 2024-04-06 14:45:00 |  9000.00 |     488000.00 |
|             34 |          4 | 2024-04-08 09:20:00 |  7000.00 |     495000.00 |
|             35 |          5 | 2024-04-10 16:30:00 | 15000.00 |     510000.00 |
|             36 |          6 | 2024-04-12 11:00:00 |  6000.00 |     516000.00 |
|             37 |          7 | 2024-04-15 13:45:00 |  8500.00 |     524500.00 |
|             38 |          8 | 2024-04-18 10:15:00 |  2500.00 |     527000.00 |
|             39 |          9 | 2024-04-21 15:00:00 | 20000.00 |     547000.00 |
|             40 |         10 | 2024-04-25 12:30:00 |  3000.00 |     550000.00 |
|             41 |         11 | 2024-05-02 09:45:00 | 28000.00 |     578000.00 |
|             42 |         12 | 2024-05-05 11:20:00 |  4500.00 |     582500.00 |
|             43 |         13 | 2024-05-08 14:10:00 | 11000.00 |     593500.00 |
|             44 |         14 | 2024-05-12 10:30:00 |  9000.00 |     602500.00 |
|             45 |         15 | 2024-05-15 16:15:00 | 12000.00 |     614500.00 |
|             46 |         16 | 2024-05-18 09:00:00 | 16000.00 |     630500.00 |
|             47 |         17 | 2024-05-21 13:30:00 |  5500.00 |     636000.00 |
|             48 |         18 | 2024-05-24 15:45:00 |  4000.00 |     640000.00 |
|             49 |         19 | 2024-05-27 11:10:00 | 75000.00 |     715000.00 |
|             50 |         20 | 2024-05-30 12:50:00 |  6500.00 |     721500.00 |
+----------------+------------+---------------------+----------+---------------+
50 rows in set (0.01 sec)

-- Q28. Display each loan payment along with the previous payment amount.
Query:
mysql> select payment_id,loan_id,payment_date,payment_amount,lag(payment_amount) over (order by payment_date) AS previous_payment_amount from loan_payments;
+------------+---------+--------------+----------------+-------------------------+
| payment_id | loan_id | payment_date | payment_amount | previous_payment_amount |
+------------+---------+--------------+----------------+-------------------------+
|          1 |       1 | 2024-02-05   |       15000.00 |                    NULL |
|         22 |      11 | 2024-02-05   |        5000.00 |                15000.00 |
|         32 |      16 | 2024-02-05   |        7000.00 |                 5000.00 |
|         12 |       6 | 2024-02-05   |        7500.00 |                 7000.00 |
|         24 |      12 | 2024-02-10   |       14000.00 |                 7500.00 |
|          4 |       2 | 2024-02-10   |        8000.00 |                14000.00 |
|         34 |      17 | 2024-02-10   |        8500.00 |                 8000.00 |
|         14 |       7 | 2024-02-10   |        9000.00 |                 8500.00 |
|          6 |       3 | 2024-02-15   |       12000.00 |                 9000.00 |
|         36 |      18 | 2024-02-15   |       10500.00 |                12000.00 |
|         26 |      13 | 2024-02-15   |        9500.00 |                10500.00 |
|         16 |       8 | 2024-02-15   |       11000.00 |                 9500.00 |
|         18 |       9 | 2024-02-20   |        6000.00 |                11000.00 |
|         38 |      19 | 2024-02-20   |       12500.00 |                 6000.00 |
|          8 |       4 | 2024-02-20   |       10000.00 |                12500.00 |
|         28 |      14 | 2024-02-20   |       13000.00 |                10000.00 |
|         40 |      20 | 2024-02-25   |       17500.00 |                13000.00 |
|         30 |      15 | 2024-02-25   |       16000.00 |                17500.00 |
|         10 |       5 | 2024-02-25   |       20000.00 |                16000.00 |
|         20 |      10 | 2024-02-25   |       18000.00 |                20000.00 |
|          2 |       1 | 2024-03-05   |       15000.00 |                18000.00 |
|         23 |      11 | 2024-03-05   |        5000.00 |                15000.00 |
|         13 |       6 | 2024-03-05   |        7500.00 |                 5000.00 |
|         33 |      16 | 2024-03-05   |        7000.00 |                 7500.00 |
|         25 |      12 | 2024-03-10   |       14000.00 |                 7000.00 |
|         15 |       7 | 2024-03-10   |        9000.00 |                14000.00 |
|         35 |      17 | 2024-03-10   |        8500.00 |                 9000.00 |
|          5 |       2 | 2024-03-10   |        8000.00 |                 8500.00 |
|         17 |       8 | 2024-03-15   |       11000.00 |                 8000.00 |
|         27 |      13 | 2024-03-15   |        9500.00 |                11000.00 |
|          7 |       3 | 2024-03-15   |       12000.00 |                 9500.00 |
|         37 |      18 | 2024-03-15   |       10500.00 |                12000.00 |
|         29 |      14 | 2024-03-20   |       13000.00 |                10500.00 |
|         19 |       9 | 2024-03-20   |        6000.00 |                13000.00 |
|          9 |       4 | 2024-03-20   |       10000.00 |                 6000.00 |
|         39 |      19 | 2024-03-20   |       12500.00 |                10000.00 |
|         31 |      15 | 2024-03-25   |       16000.00 |                12500.00 |
|         11 |       5 | 2024-03-25   |       20000.00 |                16000.00 |
|         21 |      10 | 2024-03-25   |       18000.00 |                20000.00 |
|          3 |       1 | 2024-04-05   |       15000.00 |                18000.00 |
+------------+---------+--------------+----------------+-------------------------+
40 rows in set (0.00 sec)

-- Q29. Find the top three customers based on their total loan amounts.
Query:
mysql> select customer_id,sum(loan_amount) as total_loan_amount from loans group by customer_id order by total_loan_amount desc limit 3;
+-------------+-------------------+
| customer_id | total_loan_amount |
+-------------+-------------------+
|          11 |        5500000.00 |
|           7 |        4500000.00 |
|          19 |        4000000.00 |
+-------------+-------------------+
3 rows in set (0.02 sec)

-- Q30. Using a CTE, calculate the total balance held by each customer and display customers whose total balance exceeds ₹1,00,000.
Query:
mysql> with customer_balance as (select customer_id,sum(balance) as total_balance from accounts group by customer_id) select customer_id,total_balance from customer_balance where total_balance > 100000;
+-------------+---------------+
| customer_id | total_balance |
+-------------+---------------+
|           1 |     295000.00 |
|           3 |     250000.00 |
|           5 |     395000.00 |
|           8 |     328500.00 |
|           9 |     175000.00 |
|          11 |     497000.00 |
|          13 |     251000.00 |
|          15 |     558000.00 |
|          17 |     154500.00 |
|          19 |     710000.00 |
|          20 |     364000.00 |
+-------------+---------------+
11 rows in set (0.02 sec)


