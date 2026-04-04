-- creating AML Cases

CREATE TABLE AML_Cases (
    Case_ID INT AUTO_INCREMENT PRIMARY KEY,
    Customer_ID INT,
    Customer_Name VARCHAR(100),
    Risk_Category VARCHAR(100),
    Customer_Risk_Score INT,
    Total_Alerts INT,
    Due_Diligence_Level VARCHAR(100),
    Case_Status VARCHAR(100),
    Assigned_Analyst VARCHAR(100),
    Case_Open_Date DATE,
    Review_Start_Date DATE,
    Escalation_Date DATE,
    Case_Close_Date DATE,
    SAR_STR_Required VARCHAR(100),
    Case_Notes VARCHAR(500)
);

INSERT INTO AML_Cases (
    Customer_ID,
    Customer_Name,
    Risk_Category,
    Customer_Risk_Score,
    Total_Alerts,
    Due_Diligence_Level,
    Case_Status,
    Assigned_Analyst,
    Case_Open_Date,
    Review_Start_Date,
    Escalation_Date,
    Case_Close_Date,
    SAR_STR_Required,
    Case_Notes
)

SELECT
    e.Customer_ID,
    e.Customer_Name,
    e.Risk_Category,
    e.Customer_Risk_Score,
    e.Total_Alerts,
    e.Due_Diligence_Level,

    'Open' AS Case_Status,

    CASE 
        WHEN e.Risk_Category='Critical' THEN IF(MOD(e.Customer_ID,2)=0,'Saravanan Subramaniyam','Naresh Panaiappan')
        ELSE CASE MOD(e.Customer_ID,3) WHEN 0 THEN 'Pawan Singh' WHEN 1 THEN 'Sai Prasanth' ELSE 'Krishna Prasath' END
    END AS Assigned_Analyst,

    EDD_Escalation_Date AS Case_Open_Date,
    NULL AS Review_Start_Date,
    NULL AS Escalation_Date,
    NULL AS Case_Close_Date,

    'Pending' AS SAR_STR_Required,
    'Auto-generated from EDD escalation' AS Case_Notes

FROM EDD_Workflow e
WHERE e.Risk_Category IN ('High Risk', 'Critical');



-- Start Review

UPDATE AML_Cases
SET 
    Case_Status = 'Open',
    Review_Start_Date = CURRENT_DATE,
    SAR_STR_Required = 'Initial Review',
    Case_Notes = 'Case open and under initial review'
WHERE Case_ID = 1;    -- update the case_id on reviewing

-- Start Escalate

UPDATE AML_Cases
SET 
    Case_Status = 'Escalated',
    Escalation_Date = CURRENT_DATE,
    SAR_STR_Required = 'Under Review',
    Case_Notes = 'Case escalated to senior compliance team for further investigation'
WHERE Case_ID = 2;   -- update the case_id on escalating

-- Case Closed

UPDATE AML_Cases
SET 
    Case_Status = 'Closed',
    Case_Close_Date = CURRENT_DATE,
    SAR_STR_Required = 'No',
    Case_Notes = 'Reviewed and closed with no suspicious activity found'
WHERE Case_ID = 3; -- update the case_id on closing

-- 

UPDATE AML_Cases
SET 
    Case_Status = 'Closed',
    Case_Close_Date = CURRENT_DATE,
    SAR_STR_Required = 'Yes',
    Case_Notes = 'Suspicious activity confirmed and STR filed after senior review'
WHERE Case_ID = 4; -- update the case_id on closing
