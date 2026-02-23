Create Database

CREATE DATABASE SBIBankDB;
USE SBIBankDB;


Customers Table (Parent Table)

CREATE TABLE Customers (
    Customer_ID VARCHAR(10) PRIMARY KEY, 
    Name        VARCHAR(50), 
    Age         INT,
    Gender      CHAR(1),
    Mobile      VARCHAR(15),
    Email       VARCHAR(50),
    Address     VARCHAR(100)
);

Primary Key: Customer_ID

Accounts Table

CREATE TABLE Accounts (
    Account_No   VARCHAR(10) PRIMARY KEY,
    Customer_ID  VARCHAR(10),
    Account_Type VARCHAR(30),
    Branch_ID    VARCHAR(10),
    Balance      DECIMAL(12,2),
    FOREIGN KEY (Customer_ID) REFERENCES Customers(Customer_ID)
);

PK: Account_No
FK: Customer_ID → Customers(Customer_ID)


Accounts Table

CREATE TABLE Accounts (
    Account_No   VARCHAR(10) PRIMARY KEY,
    Customer_ID  VARCHAR(10),
    Account_Type VARCHAR(30),
    Branch_ID    VARCHAR(10),
    Balance      DECIMAL(12,2),
    FOREIGN KEY (Customer_ID)
    REFERENCES Customers(Customer_ID)
);

PK: Account_No
FK: Customer_ID → Customers(Customer_ID)

Transactions Table

CREATE TABLE Transactions (
    Txn_ID        VARCHAR(10) PRIMARY KEY,
    Account_No    VARCHAR(10),
    Date          DATE,
    Type          VARCHAR(10),
    Amount        DECIMAL(12,2),
    Balance_After DECIMAL(12,2),
    Description   VARCHAR(100),
	
    FOREIGN KEY (Account_No) REFERENCES Accounts(Account_No)
);

PK: Txn_ID
FK: Account_No → Accounts(Account_No)


Loans Table

CREATE TABLE Loans (
    Loan_ID     VARCHAR(10) PRIMARY KEY,
    Customer_ID VARCHAR(10),
    Loan_Type   VARCHAR(30),
    Loan_Amount DECIMAL(15,2),
    EMI         DECIMAL(12,2),
    Tenure      INT,
    Status      VARCHAR(20),
    FOREIGN KEY (Customer_ID)
    REFERENCES Customers(Customer_ID)
);


PK: Loan_ID
FK: Customer_ID → Customers(Customer_ID)

CreditCards Table

CREATE TABLE CreditCards (
    Card_No      VARCHAR(10) PRIMARY KEY,
    Customer_ID  VARCHAR(10),
    Card_Type    VARCHAR(20),
    Limit_Amount DECIMAL(12,2),
    Outstanding  DECIMAL(12,2),
    FOREIGN KEY (Customer_ID)
    REFERENCES Customers(Customer_ID)
);

PK: Card_No
FK: Customer_ID → Customers(Customer_ID)

========================================================

Relationship Summary:

Customers → Accounts : One-to-Many

Accounts → Transactions : One-to-Many

Customers → Loans : One-to-Many

Customers → CreditCards : One-to-Many

==========================================================

Customers (Root / Parent)

I first create the Customers table.

Every customer is uniquely identified using Customer_ID (Primary Key).

This table acts as the parent for all other tables.

⬇️

Accounts (Linked to Customers)

Each customer can have multiple accounts.

Customer_ID in Accounts is a Foreign Key referencing Customers.

One customer → Many accounts.

⬇️

Transactions (Linked to Accounts)

Each account can have multiple transactions.

Account_No in Transactions is a Foreign Key.

One account → Many transactions.

⬇️

Loans (Linked to Customers)

A customer can take multiple loans.

Customer_ID in Loans is a Foreign Key.

Loan lifecycle handled using Status (Active / Closed).

⬇️

Credit Cards (Linked to Customers)

A customer can own multiple credit cards.

Customer_ID in CreditCards is a Foreign Key.

Tracks limit and outstanding balance.



========================================

Students Table (All Constraints Included)

CREATE TABLE Students (
    Student_ID     INT PRIMARY KEY,                         -- PRIMARY KEY
    Name           VARCHAR(50) NOT NULL,                    -- NOT NULL
    Email          VARCHAR(50) UNIQUE,                      -- UNIQUE
    Mobile         VARCHAR(10) UNIQUE NOT NULL,             -- UNIQUE + NOT NULL
    Age            INT CHECK (Age >= 18),                   -- CHECK
    Gender         CHAR(1) CHECK (Gender IN ('M','F')),     -- CHECK
    Degree         VARCHAR(30) NOT NULL,                    -- NOT NULL
    Passed_Out_Year INT CHECK (Passed_Out_Year >= 2000),   -- CHECK
    Course_ID      INT,                                     -- FOREIGN KEY
    Status         VARCHAR(10) DEFAULT 'Active'            -- DEFAULT
);



==============================================================
-- LIVE CLASS 

CREATE DATABASE HDFCBankDB;
USE sbiBankDB;

SELECT * FROM Customers;

CREATE TABLE Customers (
    Customer_ID VARCHAR(10) PRIMARY KEY,
    Name        VARCHAR(50),
    Age         INT,
    Gender      CHAR(1),
    Mobile      VARCHAR(15),
    Email       VARCHAR(50),
    Address     VARCHAR(100)
);

describe Customers;

INSERT INTO Customers VALUES
('C001','Ravi Kumar',32,'M','9876543210','ravi@gmail.com','Bangalore'),
('C002','Anita Sharma',28,'F','9876543211','anita@gmail.com','Hyderabad'),
('C003','Suresh Reddy',45,'M','9876543212','suresh@gmail.com','Chennai'),
('C004','Priya Singh',30,'F','9876543213','priya@gmail.com','Delhi'),
('C005','Amit Verma',38,'M','9876543214','amit@gmail.com','Pune'),
('C006','Neha Jain',26,'F','9876543215','neha@gmail.com','Mumbai'),
('C007','Rahul Mehta',41,'M','9876543216','rahul@gmail.com','Ahmedabad'),
('C008','Kiran Rao',35,'M','9876543217','kiran@gmail.com','Bangalore'),
('C009','Pooja Nair',29,'F','9876543218','pooja@gmail.com','Kochi'),
('C010','Vikas Gupta',50,'M','9876543219','vikas@gmail.com','Jaipur');

INSERT INTO Customers VALUES
('C0012','raju Kumar',32,'M','9876543210','raju@gmail.com','Bangalore');

SELECT * FROM Customers;


CREATE TABLE Accounts (
    Account_No   VARCHAR(10) PRIMARY KEY,
    Customer_ID  VARCHAR(10),
    Account_Type VARCHAR(30),
    Branch_ID    VARCHAR(10),
    Balance      DECIMAL(12,2),
    FOREIGN KEY (Customer_ID) REFERENCES Customers(Customer_ID)
);


describe Accounts;

INSERT INTO Accounts VALUES
('A001','C001','Savings','B01',50000),
('A002','C002','Current','B02',120000),
('A003','C003','Savings','B01',80000),
('A004','C004','Savings','B03',45000),
('A005','C005','Current','B02',200000),
('A006','C006','Savings','B04',30000),
('A007','C007','Savings','B03',95000),
('A008','C008','Current','B01',150000),
('A009','C009','Savings','B04',60000),
('A010','C010','Savings','B02',110000);

SELECT * FROM Customers;

SELECT * FROM Accounts;


INSERT INTO Accounts VALUES
('A0011','C001','Savings','B01',50000);

INSERT INTO Accounts VALUES
('A0012','C0012','Savings','B012',60000);


CREATE TABLE Transactions (
    Txn_ID        VARCHAR(10) PRIMARY KEY,
    Account_No    VARCHAR(10),
    Customer_ID  VARCHAR(10),
    Date          DATE,
    Type          VARCHAR(10),
    Amount        DECIMAL(12,2),
    Balance_After DECIMAL(12,2),
    Description   VARCHAR(100),
    FOREIGN KEY (Account_No)
    REFERENCES Accounts(Account_No),
    FOREIGN KEY (Customer_ID)
    REFERENCES Accounts(Account_No)
);

describe Transactions;


-- Students Table (All Constraints Included)

CREATE TABLE Students (
    Student_ID     INT PRIMARY KEY,                         -- PRIMARY KEY
    Name           VARCHAR(50) NOT NULL,                    -- NOT NULL
    Email          VARCHAR(50) UNIQUE,                      -- UNIQUE
    Mobile         VARCHAR(10) UNIQUE NOT NULL,             -- UNIQUE + NOT NULL
    Age            INT CHECK (Age >= 18),                   -- CHECK
    Gender         CHAR(1) CHECK (Gender IN ('M','F')),     -- CHECK
    Degree         VARCHAR(30) NOT NULL,                    -- NOT NULL
    Passed_Out_Year INT CHECK (Passed_Out_Year >= 2000),   -- CHECK
    Course_ID      INT,                                     -- FOREIGN KEY
    Status         VARCHAR(10) DEFAULT 'Active'            -- DEFAULT
);

describe Students;






