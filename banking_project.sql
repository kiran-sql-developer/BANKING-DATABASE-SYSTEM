-- BANKING DATABASE SYSTEM PROJECT

CREATE DATABASE banking_db;
USE banking_db;

-- Tables
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE Accounts (
    account_id INT PRIMARY KEY,
    customer_id INT,
    account_type VARCHAR(20),
    balance DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Transactions (
    transaction_id INT PRIMARY KEY,
    account_id INT,
    amount DECIMAL(10,2),
    transaction_type VARCHAR(10),
    transaction_date DATE,
    FOREIGN KEY (account_id) REFERENCES Accounts(account_id)
);

-- Insert Data
INSERT INTO Customers VALUES
(1, 'Ravi', 'Hyderabad'),
(2, 'Sita', 'Chennai'),
(3, 'Rahul', 'Bangalore');

INSERT INTO Accounts VALUES
(101, 1, 'Savings', 5000),
(102, 2, 'Current', 8000),
(103, 3, 'Savings', 12000);

INSERT INTO Transactions VALUES
(1, 101, 2000, 'deposit', '2024-01-01'),
(2, 101, 500, 'withdraw', '2024-01-02'),
(3, 102, 3000, 'deposit', '2024-01-03'),
(4, 103, 1000, 'withdraw', '2024-01-04'),
(5, 103, 2000, 'deposit', '2024-01-05');

-- Queries

SELECT c.name, a.account_id, a.balance
FROM Customers c
JOIN Accounts a ON c.customer_id = a.customer_id;

SELECT c.name, t.amount, t.transaction_type, t.transaction_date
FROM Transactions t
JOIN Accounts a ON t.account_id = a.account_id
JOIN Customers c ON a.customer_id = c.customer_id;

SELECT account_id, SUM(amount) AS total_deposit
FROM Transactions
WHERE transaction_type = 'deposit'
GROUP BY account_id;

SELECT SUM(amount) AS total_withdraw
FROM Transactions
WHERE transaction_type = 'withdraw';

SELECT * FROM Accounts
ORDER BY balance DESC
LIMIT 1;

SELECT c.name, a.balance
FROM Customers c
JOIN Accounts a ON c.customer_id = a.customer_id
WHERE a.balance > 5000;

SELECT * FROM Transactions
ORDER BY transaction_date DESC
LIMIT 3;
