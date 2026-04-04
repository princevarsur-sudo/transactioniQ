create database AML_KYC_Analytics;

-- Customers Table creation & import values from excel

CREATE TABLE Customers (
    Customer_id INT PRIMARY KEY,
    Customer_Name VARCHAR(100),
    Age int,
    Tax_Id VARCHAR(100),
    National_Id VARCHAR(100),
    Occupation VARCHAR(100),
    City VARCHAR(100),
	Country VARCHAR(100),
    Join_Date date
);

-- KYC Table creation & import values from excel

CREATE TABLE KYC_Profiles (
    Customer_id INT PRIMARY KEY,
    Customer_Name VARCHAR(100),
    Tax_ID_Status VARCHAR(100),
    National_ID_Status VARCHAR(100),
    KYC_Status VARCHAR(100),

    FOREIGN KEY (customer_id)
        REFERENCES Customers(customer_id)
);

-- Accounts Table creation & import values from excel

CREATE TABLE Accounts (
    Account_Number bigint PRIMARY KEY,
    Customer_id INT,
    Customer_Name VARCHAR(100),
    Country VARCHAR(100),
    Account_Type VARCHAR(100),
    Balance DECIMAL(18,2),
    
    FOREIGN KEY (customer_id)
        REFERENCES Customers(customer_id)
);

-- Transactions Table creation & import values from excel

CREATE TABLE Transactions (
    Transaction_ID VARCHAR(100) PRIMARY KEY,
    Account_Number bigint,
    Customer_id INT,
    Transaction_Date DATE,
    Transaction_Type varchar(100),
    Channel varchar(100),
    Amount decimal(18,2),

    FOREIGN KEY (Account_Number)
        REFERENCES Accounts(Account_Number),

    FOREIGN KEY (customer_id)
        REFERENCES Customers(customer_id)
);

-- Country_Risk Table creation & import values from excel

CREATE TABLE Country_Risk (
    Country VARCHAR(100) PRIMARY KEY,
    Country_Score int
);

-- Sanctions_List Table creation & import values from excel

CREATE TABLE Sanctions_List (
    Customer_id INT PRIMARY KEY,
    Customer_Name VARCHAR(100),
    Account_Number bigint,
    Country VARCHAR(100),
    Sanctions_List varchar(100),
    Alias_Name VARCHAR(100)
);
