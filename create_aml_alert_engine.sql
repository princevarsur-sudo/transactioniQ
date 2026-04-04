-- Creating AML Alerts

CREATE TABLE AML_Alerts AS

WITH Country_Thresholds AS (
    SELECT 'India' AS Country, 50000 AS High_Value, 40000 AS High_Cash, 10000 AS Structuring
    UNION ALL SELECT 'USA',100000,50000,15000
    UNION ALL SELECT 'UK',80000,40000,12000
    UNION ALL SELECT 'UAE',75000,45000,12000
    UNION ALL SELECT 'Singapore',80000,50000,12000
),

Base_Data AS (
    SELECT 
        t.Transaction_ID,
        t.Transaction_Date,
        a.Account_Number,
        a.Customer_ID,
        c.Customer_Name,
        t.Amount,
        t.Transaction_Type,
        t.Channel,
        a.Country,
        a.Balance,
        a.Account_Type
    FROM Transactions t
    JOIN Accounts a ON t.Account_Number = a.Account_Number
    JOIN Customers c ON a.Customer_ID = c.Customer_ID
),

High_Value AS (
    SELECT 
        b.Customer_ID,
        b.Account_Number,
        b.Transaction_Date,
        MAX(b.Amount) AS Alert_Amount,
        CONCAT('High Value ', MIN(b.Transaction_Type), ' Transaction') AS Alert_Type,
        8 AS Transaction_Score
    FROM Base_Data b
    JOIN Country_Thresholds ct ON b.Country = ct.Country
    WHERE b.Amount > ct.High_Value
    GROUP BY b.Customer_ID, b.Account_Number, b.Transaction_Date
),

High_Cash AS (
    SELECT 
        b.Customer_ID,
        b.Account_Number,
        b.Transaction_Date,
        SUM(b.Amount) AS Alert_Amount,
        'High Cash Usage' AS Alert_Type,
        6 AS Transaction_Score
    FROM Base_Data b
    JOIN Country_Thresholds ct ON b.Country = ct.Country
    WHERE b.Channel='Cash'
    GROUP BY b.Customer_ID, b.Account_Number, b.Transaction_Date
    HAVING SUM(b.Amount) > MAX(ct.High_Cash)
),

Structuring AS (
    SELECT
        b.Customer_ID,
        b.Account_Number,
        b.Transaction_Date,
        SUM(b.Amount) AS Alert_Amount,
        'Structuring Pattern' AS Alert_Type,
        6 AS Transaction_Score
    FROM Base_Data b
    JOIN Country_Thresholds ct ON b.Country = ct.Country
    WHERE b.Amount < ct.Structuring
    GROUP BY b.Customer_ID, b.Account_Number, b.Transaction_Date
    HAVING COUNT(*) >= 3
),

Balance_Usage_Spike AS (
    SELECT
        b.Customer_ID,
        b.Account_Number,
        b.Transaction_Date,
        MAX(b.Amount) AS Alert_Amount,
        'Balance Usage Spike' AS Alert_Type,
        8 AS Transaction_Score
    FROM Base_Data b
    WHERE b.Transaction_Type='Debit'
      AND (
            (b.Account_Type='Savings' AND b.Amount > b.Balance * 0.8)
         OR (b.Account_Type='Current' AND b.Amount > b.Balance * 0.6)
          )
    GROUP BY b.Customer_ID, b.Account_Number, b.Transaction_Date
),

Sanctions_Match AS (
    SELECT DISTINCT
        c.Customer_ID,
        a.Account_Number,
        CURRENT_DATE AS Transaction_Date,
        0 AS Alert_Amount,
        'Sanctions Match' AS Alert_Type,
        0 AS Transaction_Score
    FROM Customers c
    JOIN sanctions_list s 
        ON c.Customer_Name = s.Customer_Name
    JOIN Accounts a 
        ON c.Customer_ID = a.Customer_ID
        ),

Incomplete_KYC AS (
    SELECT
        k.Customer_ID,
        a.Account_Number,
        CURRENT_DATE AS Transaction_Date,
        0 AS Alert_Amount,
        'Incomplete KYC' AS Alert_Type,
        0 AS Transaction_Scorekyc_profiles
    FROM kyc_profiles k
    JOIN Accounts a ON k.Customer_ID = a.Customer_ID
    WHERE k.KYC_Status <> 'Complete'
)

SELECT * FROM High_Value
UNION ALL
SELECT * FROM High_Cash
UNION ALL
SELECT * FROM Structuring
UNION ALL
SELECT * FROM Balance_Usage_Spike
UNION ALL
SELECT * FROM Sanctions_Match
UNION ALL
SELECT * FROM Incomplete_KYC;

