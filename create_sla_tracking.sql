-- Track SLA 

CREATE TABLE SLA_Tracking AS
SELECT *,
    -- Overall SLA
    CASE
        WHEN Review_SLA_Status='SLA Breach'
          OR Escalation_SLA_Status='SLA Breach'
          OR Closure_SLA_Status='SLA Breach'
        THEN 'SLA Breach'
        WHEN Case_Status='Open' OR Case_Status='Escalated'
        THEN 'Open'
        ELSE 'Within SLA'
    END AS SLA_Status
FROM (
    SELECT 
        Case_ID,
        Customer_Name,
        Case_Status,
        Case_Open_Date,
        Review_Start_Date,
        Escalation_Date,
        Case_Close_Date,
        Risk_Category,

        -- REVIEW SLA
        CASE
            WHEN Review_Start_Date IS NOT NULL 
                 AND DATEDIFF(Review_Start_Date, Case_Open_Date) <= 
                     CASE WHEN Risk_Category='Critical' THEN 1 ELSE 2 END
            THEN 'Within SLA'
            WHEN Review_Start_Date IS NOT NULL 
                 AND DATEDIFF(Review_Start_Date, Case_Open_Date) > 
                     CASE WHEN Risk_Category='Critical' THEN 1 ELSE 2 END
            THEN 'SLA Breach'
            ELSE 
                 CASE 
                     WHEN DATEDIFF('2026-02-10', Case_Open_Date) >
                          CASE WHEN Risk_Category='Critical' THEN 1 ELSE 2 END
                     THEN 'SLA Breach'
                     ELSE 'Pending'
                 END
        END AS Review_SLA_Status,

        -- ESCALATION SLA
        CASE
            WHEN Case_Close_Date IS NOT NULL THEN 'Closed'
            WHEN Escalation_Date IS NOT NULL 
                 AND DATEDIFF(Escalation_Date, Case_Open_Date) <= 
                     CASE WHEN Risk_Category='Critical' THEN 3 ELSE 5 END
            THEN 'Within SLA'
            WHEN Escalation_Date IS NOT NULL 
                 AND DATEDIFF(Escalation_Date, Case_Open_Date) > 
                     CASE WHEN Risk_Category='Critical' THEN 3 ELSE 5 END
            THEN 'SLA Breach'
            ELSE
                 CASE
                     WHEN DATEDIFF('2026-02-10', Case_Open_Date) >
                          CASE WHEN Risk_Category='Critical' THEN 3 ELSE 5 END
                     THEN 'SLA Breach'
                     ELSE 'Pending'
                 END
        END AS Escalation_SLA_Status,

        -- CLOSURE SLA
        CASE
            WHEN Case_Close_Date IS NOT NULL 
                 AND DATEDIFF(Case_Close_Date, Case_Open_Date) <= 
                     CASE WHEN Risk_Category='Critical' THEN 5 ELSE 7 END
            THEN 'Within SLA'
            WHEN Case_Close_Date IS NOT NULL 
                 AND DATEDIFF(Case_Close_Date, Case_Open_Date) > 
                     CASE WHEN Risk_Category='Critical' THEN 5 ELSE 7 END
            THEN 'SLA Breach'
            ELSE
                 CASE
                     WHEN DATEDIFF('2026-02-10', Case_Open_Date) >     -- report runned date
                          CASE WHEN Risk_Category='Critical' THEN 5 ELSE 7 END
                     THEN 'SLA Breach'
                     ELSE 'Open Case'
                 END
        END AS Closure_SLA_Status,

        -- TOTAL AGING DAYS (as of 2026-02-10)
        CASE
            WHEN Case_Close_Date IS NOT NULL THEN DATEDIFF(Case_Close_Date, Case_Open_Date)
            WHEN Escalation_Date IS NOT NULL THEN DATEDIFF(Escalation_Date, Case_Open_Date)
            ELSE DATEDIFF('2026-02-10', Case_Open_Date)
        END AS SLA_Aging_Days

    FROM AML_Cases
) AS t;




