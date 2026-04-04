CREATE TABLE Compliance_Score AS

WITH Occupation_Score AS (
    SELECT 
        C.Customer_ID,
        C.Customer_Name,
        C.Occupation,
        C.Country,

        CASE 
			WHEN C.Occupation LIKE '%Parliament Member%'
              OR C.Occupation LIKE '%Minister%'
              OR C.Occupation LIKE '%Judge%'
              OR C.Occupation LIKE '%Mayor%'
              OR C.Occupation LIKE '%Advocate%' 
            THEN 50
        
            WHEN C.Occupation LIKE '%Banker%' 
              OR C.Occupation LIKE '%Entrepreneur%' 
              OR C.Occupation LIKE '%Trader%' 
              OR C.Occupation LIKE '%Consultant%' 
              OR C.Occupation LIKE '%Consultant%' 
              OR C.Occupation LIKE '%Director%' 
              OR C.Occupation LIKE '%Executive%' 
            THEN 40

            WHEN C.Occupation LIKE '%Manager%' 
              OR C.Occupation LIKE '%Engineer%' 
              OR C.Occupation LIKE '%Architect%' 
              OR C.Occupation LIKE '%Auditor%' 
              OR C.Occupation LIKE '%Chartered Accountant%' 
            THEN 25

            ELSE 15
        END AS Occupation_Score
    FROM Customers C
),

KYC_Score AS (
    SELECT 
        K.Customer_ID,
        CASE 
            WHEN K.KYC_Status = 'Complete' THEN 0
            ELSE 30
        END AS KYC_Score
    FROM kyc_profiles K
),

Sanctions_Score AS (
    SELECT 
        C.Customer_ID,
        CASE 
            WHEN S.Customer_Name IS NOT NULL THEN 30
            ELSE 0
        END AS Sanctions_Score
    FROM Customers C
    LEFT JOIN sanctions_list S
        ON C.Customer_Name = S.Customer_Name
)

SELECT 
    OS.Customer_ID,
    OS.Customer_Name,
    OS.Occupation,
    OS.Country,
    OS.Occupation_Score,
    CR.Country_Score,
    KS.KYC_Score,
    SS.Sanctions_Score,

    ( OS.Occupation_Score
    + CR.Country_Score
    + KS.KYC_Score
    + SS.Sanctions_Score ) AS Compliance_Score

FROM Occupation_Score OS
JOIN country_risk CR
    ON OS.Country = CR.Country
LEFT JOIN KYC_Score KS
    ON OS.Customer_ID = KS.Customer_ID
LEFT JOIN Sanctions_Score SS
    ON OS.Customer_ID = SS.Customer_ID;



-- Calculate Transaction Score

CREATE TABLE Transaction_Score AS
SELECT 
    Customer_ID,
    
    COUNT(*) AS Total_Alerts,                         
    SUM(Transaction_Score) AS Transaction_Score

FROM AML_Alerts
GROUP BY Customer_ID;




-- Calculate Customer_Risk_Score (compliance_score + transaction_score)

CREATE TABLE customer_risk_score AS
SELECT 
    cs.Customer_ID,
    cs.Customer_Name,
    cs.Country,
    cs.Occupation,

    cs.Compliance_Score,
    COALESCE(ts.Transaction_Score,0) AS Transaction_Score,

    -- Weighted Score (60% Compliance, 40% Transaction)
    (cs.Compliance_Score * 0.6 + COALESCE(ts.Transaction_Score,0) * 0.4)
        AS Customer_Risk_Score,

    CASE 

        /* 🔴 HARD OVERRIDE RULE */
        WHEN kp.KYC_Status = 'Incomplete'
             OR sl.Customer_ID IS NOT NULL
        THEN 'Critical'

        /* 🟠 Weighted Thresholds */
        WHEN (cs.Compliance_Score * 0.6 + COALESCE(ts.Transaction_Score,0) * 0.4) >= 81 
            THEN 'Critical'

        WHEN (cs.Compliance_Score * 0.6 + COALESCE(ts.Transaction_Score,0) * 0.4) >= 61 
            THEN 'High Risk'

        WHEN (cs.Compliance_Score * 0.6 + COALESCE(ts.Transaction_Score,0) * 0.4) >= 36 
            THEN 'Medium Risk'

        ELSE 'Low Risk'
    END AS Risk_Category

FROM compliance_score cs

LEFT JOIN transaction_score ts
    ON cs.Customer_ID = ts.Customer_ID

LEFT JOIN kyc_profiles kp
    ON cs.Customer_ID = kp.Customer_ID

LEFT JOIN sanctions_list sl
    ON cs.Customer_ID = sl.Customer_ID;
