-- create EDD Workflow

CREATE TABLE EDD_Workflow AS
SELECT 
    crs.Customer_ID,
    crs.Customer_Name,
    crs.Country,
    crs.Occupation,

    crs.Customer_Risk_Score,
    crs.Risk_Category,

    ts.Total_Alerts,
    ts.Transaction_Score,

    CASE
        WHEN crs.Risk_Category = 'Critical' THEN 'Immediate EDD + STR Filing'
        WHEN crs.Risk_Category = 'High Risk' THEN 'EDD Required'
    END AS Due_Diligence_Level,

    CASE
        WHEN crs.Risk_Category = 'Critical' THEN 'Urgent'
        WHEN crs.Risk_Category = 'High Risk' THEN 'High'
    END AS Review_Priority,

    CASE
        WHEN crs.Risk_Category = 'Critical' 
            THEN 'Regulatory override or extreme alert severity'

        WHEN crs.Risk_Category = 'High Risk' 
            THEN 'Elevated composite risk from compliance and transactions'
    END AS EDD_Reason,

    CURRENT_DATE AS EDD_Escalation_Date

FROM customer_risk_score crs

LEFT JOIN transaction_score ts
    ON crs.Customer_ID = ts.Customer_ID

WHERE crs.Risk_Category IN ('High Risk', 'Critical');


