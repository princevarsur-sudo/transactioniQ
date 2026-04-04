-- SAR/STR Filing

CREATE TABLE SAR_STR_Filing AS
SELECT
    AML.Case_ID,
    AML.Customer_ID,
    AML.Customer_Name,
    AML.Risk_Category,
    AML.Due_Diligence_Level,
    AML.Assigned_Analyst,
    'Filed' AS SAR_STR_Status,

    -- Filing date based on when the analyst confirms the suspicious activity and closes the case
    
    DATE_ADD(AML.Case_Close_Date, INTERVAL 5 DAY) AS SAR_STR_Filing_Date,

    -- Major STR reason (priority order)
    CASE 
        WHEN MAX(A.Alert_Type = 'Sanctions Match') = 1 THEN 'Sanctions Match'
        WHEN MAX(A.Alert_Type = 'Incomplete KYC') = 1 THEN 'Incomplete KYC'
        WHEN MAX(A.Alert_Type IN ('High Value debit Transaction','High Value credit transaction')) = 1 
             THEN 'High Value Transactions'
        WHEN MAX(A.Alert_Type = 'Balance Usage Spike') = 1 THEN 'Balance Usage Spike'
        WHEN MAX(A.Alert_Type = 'Structuring Pattern') = 1 THEN 'Structuring Pattern'
        WHEN MAX(A.Alert_Type = 'High Cash Usage') = 1 THEN 'High Cash Usage'
        ELSE 'Other'
    END AS SAR_STR_Reason,

    -- Consolidated STR notes
    CONCAT(
        IF(MAX(A.Alert_Type = 'Sanctions Match') = 1, 
           'Sanctions match detected', ''),

        IF(MAX(A.Alert_Type = 'Incomplete KYC') = 1,
           IF(MAX(A.Alert_Type = 'Sanctions Match') = 1,' | ','') 
           ,''
        ),

        IF(MAX(A.Alert_Type = 'Incomplete KYC') = 1,
           'Customer KYC documentation incomplete or pending verification',''),

        IF(
           (MAX(A.Alert_Type = 'Sanctions Match') = 1 
            OR MAX(A.Alert_Type = 'Incomplete KYC') = 1)
           AND COUNT(CASE WHEN A.Alert_Type NOT IN ('Sanctions Match','Incomplete KYC') THEN 1 END) > 0, 
           ' | ', 
           ''
        ),

        IF(COUNT(CASE WHEN A.Alert_Type NOT IN ('Sanctions Match','Incomplete KYC') THEN 1 END) > 0,
           'Multiple suspicious transactions detected, indicating potential structuring, layering, or cash risk.',
           ''
        )
    ) AS SAR_STR_Notes

FROM AML_Cases AML
JOIN AML_Alerts A 
    ON AML.Customer_ID = A.Customer_ID

WHERE AML.SAR_STR_REQUIRED = 'Yes'
  AND AML.Case_Status = 'Closed'
  AND AML.Risk_Category IN ('High Risk','Critical')

GROUP BY 
    AML.Case_ID,
    AML.Customer_ID,
    AML.Customer_Name,
    AML.Risk_Category,
    AML.Due_Diligence_Level,
    AML.Assigned_Analyst,
    AML.Case_Close_Date;
    
    
    
