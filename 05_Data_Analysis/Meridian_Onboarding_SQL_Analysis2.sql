USE meridian_onboarding;

SELECT
    Application_Status,
    COUNT(*) AS Total_Applications
FROM applications
GROUP BY Application_Status
ORDER BY Total_Applications DESC;

SELECT
    Current_Department,
    COUNT(*) AS Total_Applications
FROM applications
GROUP BY Current_Department
ORDER BY Total_Applications DESC;

SELECT
    Application_Priority,
    COUNT(*) AS Total_Applications
FROM applications
GROUP BY Application_Priority
ORDER BY Total_Applications DESC;

SELECT
    Drop_Off_Flag,
    COUNT(*) AS Total_Applications
FROM applications
GROUP BY Drop_Off_Flag
ORDER BY Total_Applications DESC;

SELECT 
    Drop_Off_Reason, COUNT(*) AS Total_DropOffs
FROM
    applications
WHERE
    Drop_Off_Flag = 'Yes'
GROUP BY Drop_Off_Reason
ORDER BY Total_DropOffs DESC;

SELECT
    Current_Department,
    Application_Status,
    COUNT(*) AS Total_Applications
FROM applications
GROUP BY
    Current_Department,
    Application_Status
ORDER BY
    Current_Department,
    Total_Applications DESC;
    
    SELECT
    COUNT(*) AS Completed_Applications,
    ROUND(
        AVG(DATEDIFF(Onboarding_Completion_Date, Submission_Date)),
        2
    ) AS Average_Completion_Days
FROM applications
WHERE Application_Status = 'Onboarding Completed';

SELECT
    ROUND(AVG(DATEDIFF(Dept_A_End_Date, Dept_A_Start_Date)), 2)
        AS Dept_A_Avg_Days,
    ROUND(AVG(DATEDIFF(Dept_B_End_Date, Dept_B_Start_Date)), 2)
        AS Dept_B_Avg_Days,
    ROUND(AVG(DATEDIFF(Dept_C_End_Date, Dept_C_Start_Date)), 2)
        AS Dept_C_Avg_Days
FROM applications
WHERE Application_Status = 'Onboarding Completed';

SELECT
    COUNT(*) AS Records_With_Both_Dates,
    SUM(DATEDIFF(Dept_B_End_Date, Dept_B_Start_Date))
        AS Total_Processing_Days,
    ROUND(
        AVG(DATEDIFF(Dept_B_End_Date, Dept_B_Start_Date)), 2
    ) AS Average_Processing_Days
FROM applications
WHERE Application_Status = 'Onboarding Completed'
AND Dept_B_Start_Date IS NOT NULL
AND Dept_B_End_Date IS NOT NULL;

SELECT
    ROUND(AVG(DATEDIFF(Dept_A_End_Date, Dept_A_Start_Date)), 2)
        AS Dept_A_Avg_Days,
    ROUND(AVG(DATEDIFF(Dept_B_End_Date, Dept_B_Start_Date)), 2)
        AS Dept_B_Avg_Days,
    ROUND(AVG(DATEDIFF(Dept_C_End_Date, Dept_C_Start_Date)), 2)
        AS Dept_C_Avg_Days
FROM applications;

SELECT
    c.Customer_Type,
    COUNT(a.Application_ID) AS Total_Applications
FROM applications a
JOIN customers c
    ON a.Customer_ID = c.Customer_ID
GROUP BY c.Customer_Type
ORDER BY Total_Applications DESC;

SELECT
    Document_Status,
    COUNT(*) AS Total_Document_Packets
FROM documents
GROUP BY Document_Status
ORDER BY Total_Document_Packets DESC;

SELECT
    Verification_Outcome,
    COUNT(*) AS Total_Verifications
FROM verification
GROUP BY Verification_Outcome
ORDER BY Total_Verifications DESC;

SELECT
    Error_Flag,
    COUNT(*) AS Total_Verifications
FROM verification
GROUP BY Error_Flag
ORDER BY Total_Verifications DESC;

SELECT
    Error_Category,
    COUNT(*) AS Total_Errors
FROM verification
WHERE Error_Flag = 'Yes'
GROUP BY Error_Category
ORDER BY Total_Errors DESC;

SELECT
    Additional_Review_Flag,
    COUNT(*) AS Total_Records
FROM verification
GROUP BY Additional_Review_Flag
ORDER BY Total_Records DESC;

SELECT
    COUNT(*) AS Completed_Verifications,
    ROUND(
        AVG(DATEDIFF(Verification_Completion_Date, Verification_Start_Date)),
        2
    ) AS Avg_Verification_Days
FROM verification
WHERE Verification_Start_Date IS NOT NULL
AND Verification_Completion_Date IS NOT NULL;

SELECT
    FollowUp_Status,
    COUNT(*) AS Total_FollowUps
FROM followups
GROUP BY FollowUp_Status
ORDER BY Total_FollowUps DESC;

SELECT
    Customer_Response_Received,
    COUNT(*) AS Total_FollowUps
FROM followups
GROUP BY Customer_Response_Received
ORDER BY Total_FollowUps DESC;

SELECT
    Escalation_Flag,
    COUNT(*) AS Total_FollowUps
FROM followups
GROUP BY Escalation_Flag
ORDER BY Total_FollowUps DESC;

SELECT
    Escalation_Flag,
    COUNT(*) AS Total_Overdue_FollowUps
FROM followups
WHERE FollowUp_Status = 'Overdue'
GROUP BY Escalation_Flag
ORDER BY Total_Overdue_FollowUps DESC;

SELECT
    FollowUp_Channel,
    COUNT(*) AS Total_FollowUps
FROM followups
GROUP BY FollowUp_Channel
ORDER BY Total_FollowUps DESC;

SELECT
    FollowUp_Channel,
    COUNT(*) AS Total_FollowUps,
    SUM(Customer_Response_Received = 'Yes') AS Responses_Received,
    ROUND(
        SUM(Customer_Response_Received = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS Response_Rate_Percent
FROM followups
GROUP BY FollowUp_Channel
ORDER BY Response_Rate_Percent DESC;

SELECT
    COUNT(*) AS Completed_FollowUps,
    ROUND(
        AVG(DATEDIFF(FollowUp_Completed_Date, FollowUp_Created_Date)),
        2
    ) AS Avg_Completion_Days
FROM followups
WHERE FollowUp_Status = 'Completed'
AND FollowUp_Completed_Date IS NOT NULL;

SELECT
    COUNT(*) AS Late_Completed_FollowUps,
    ROUND(
        AVG(DATEDIFF(FollowUp_Completed_Date, FollowUp_Due_Date)),
        2
    ) AS Avg_Days_Late
FROM followups
WHERE FollowUp_Status = 'Completed'
AND FollowUp_Completed_Date IS NOT NULL
AND FollowUp_Completed_Date > FollowUp_Due_Date;

SELECT
    CASE
        WHEN FollowUp_Completed_Date <= FollowUp_Due_Date
        THEN 'On Time or Early'
        ELSE 'Late'
    END AS Completion_Timing,
    COUNT(*) AS Total_FollowUps
FROM followups
WHERE FollowUp_Status = 'Completed'
AND FollowUp_Completed_Date IS NOT NULL
GROUP BY Completion_Timing;

SELECT
    a.Application_Status,
    COUNT(*) AS Overdue_FollowUps
FROM followups f
JOIN applications a
    ON f.Application_ID = a.Application_ID
WHERE f.FollowUp_Status = 'Overdue'
GROUP BY a.Application_Status
ORDER BY Overdue_FollowUps DESC;

SELECT
    a.Current_Department,
    COUNT(*) AS Overdue_FollowUps
FROM followups f
JOIN applications a
    ON f.Application_ID = a.Application_ID
WHERE f.FollowUp_Status = 'Overdue'
GROUP BY a.Current_Department
ORDER BY Overdue_FollowUps DESC;

SELECT
    a.Current_Department,
    f.FollowUp_Status,
    COUNT(*) AS Total_FollowUps
FROM followups f
JOIN applications a
    ON f.Application_ID = a.Application_ID
GROUP BY
    a.Current_Department,
    f.FollowUp_Status
ORDER BY
    a.Current_Department,
    Total_FollowUps DESC;
    
    SELECT
    a.Application_Priority,
    COUNT(*) AS Overdue_FollowUps
FROM followups f
JOIN applications a
    ON f.Application_ID = a.Application_ID
WHERE f.FollowUp_Status = 'Overdue'
GROUP BY a.Application_Priority
ORDER BY Overdue_FollowUps DESC;

SELECT
    a.Application_Priority,
    f.FollowUp_Status,
    COUNT(*) AS Total_FollowUps
FROM followups f
JOIN applications a
    ON f.Application_ID = a.Application_ID
GROUP BY
    a.Application_Priority,
    f.FollowUp_Status
ORDER BY
    a.Application_Priority,
    Total_FollowUps DESC;
    
    SELECT
    a.Application_Status,
    d.Document_Status,
    COUNT(*) AS Total_Applications
FROM applications a
JOIN documents d
    ON a.Application_ID = d.Application_ID
GROUP BY
    a.Application_Status,
    d.Document_Status
ORDER BY
    a.Application_Status,
    Total_Applications DESC;
    
    SELECT
    a.Application_Status,
    v.Verification_Outcome,
    COUNT(*) AS Total_Applications
FROM applications a
JOIN verification v
    ON a.Application_ID = v.Application_ID
GROUP BY
    a.Application_Status,
    v.Verification_Outcome
ORDER BY
    a.Application_Status,
    Total_Applications DESC;
    
    SELECT
    d.Document_Status,
    v.Verification_Outcome,
    COUNT(*) AS Total_Records
FROM documents d
JOIN verification v
    ON d.Application_ID = v.Application_ID
GROUP BY
    d.Document_Status,
    v.Verification_Outcome
ORDER BY
    d.Document_Status,
    Total_Records DESC;
    
    SELECT
    COUNT(*) AS Total_FollowUps,
    COUNT(DISTINCT Application_ID) AS Applications_With_FollowUps,
    ROUND(
        COUNT(*) * 1.0 / COUNT(DISTINCT Application_ID),
        2
    ) AS Avg_FollowUps_Per_Application
FROM followups;

SELECT
    f.FollowUp_Status,
    COUNT(DISTINCT f.Application_ID) AS Total_Applications
FROM followups f
WHERE f.FollowUp_Status IN ('Pending', 'Overdue')
GROUP BY f.FollowUp_Status
ORDER BY Total_Applications DESC;

SELECT
    a.Current_Department,
    COUNT(*) AS Total_FollowUps,
    SUM(f.FollowUp_Status = 'Overdue') AS Overdue_FollowUps,
    ROUND(
        SUM(f.FollowUp_Status = 'Overdue') * 100.0 / COUNT(*),
        2
    ) AS Overdue_Rate_Percent
FROM followups f
JOIN applications a
    ON f.Application_ID = a.Application_ID
GROUP BY a.Current_Department
ORDER BY Overdue_Rate_Percent DESC;

SELECT
    a.Application_Priority,
    COUNT(*) AS Total_FollowUps,
    SUM(f.FollowUp_Status = 'Overdue') AS Overdue_FollowUps,
    ROUND(
        SUM(f.FollowUp_Status = 'Overdue') * 100.0 / COUNT(*),
        2
    ) AS Overdue_Rate_Percent
FROM followups f
JOIN applications a
    ON f.Application_ID = a.Application_ID
GROUP BY a.Application_Priority
ORDER BY Overdue_Rate_Percent DESC;

SELECT
    a.Application_Priority,
    COUNT(*) AS Total_FollowUps,
    SUM(f.Customer_Response_Received = 'Yes') AS Responses_Received,
    ROUND(
        SUM(f.Customer_Response_Received = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS Response_Rate_Percent
FROM followups f
JOIN applications a
    ON f.Application_ID = a.Application_ID
GROUP BY a.Application_Priority
ORDER BY Response_Rate_Percent DESC;

SELECT
    a.Current_Department,
    COUNT(*) AS Total_FollowUps,
    SUM(f.Escalation_Flag = 'Yes') AS Escalated_FollowUps,
    ROUND(
        SUM(f.Escalation_Flag = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS Escalation_Rate_Percent
FROM followups f
JOIN applications a
    ON f.Application_ID = a.Application_ID
GROUP BY a.Current_Department
ORDER BY Escalation_Rate_Percent DESC;

SELECT
    a.Current_Department,
    COUNT(*) AS Overdue_Not_Escalated
FROM followups f
JOIN applications a
    ON f.Application_ID = a.Application_ID
WHERE f.FollowUp_Status = 'Overdue'
AND f.Escalation_Flag = 'No'
GROUP BY a.Current_Department
ORDER BY Overdue_Not_Escalated DESC;

SELECT
    Current_Department,
    COUNT(*) AS Total_DropOffs
FROM applications
WHERE Drop_Off_Flag = 'Yes'
GROUP BY Current_Department
ORDER BY Total_DropOffs DESC;

SELECT
    Current_Department,
    Drop_Off_Reason,
    COUNT(*) AS Total_DropOffs
FROM applications
WHERE Drop_Off_Flag = 'Yes'
GROUP BY
    Current_Department,
    Drop_Off_Reason
ORDER BY
    Total_DropOffs DESC;
    
    SELECT
    a.Current_Department,
    COUNT(*) AS Completed_FollowUps,
    ROUND(
        AVG(DATEDIFF(f.FollowUp_Completed_Date, f.FollowUp_Created_Date)),
        2
    ) AS Avg_Completion_Days
FROM followups f
JOIN applications a
    ON f.Application_ID = a.Application_ID
WHERE f.FollowUp_Status = 'Completed'
AND f.FollowUp_Completed_Date IS NOT NULL
GROUP BY a.Current_Department
ORDER BY Avg_Completion_Days DESC;

SELECT
    a.Current_Department,
    COUNT(*) AS Late_Completed_FollowUps,
    ROUND(
        AVG(DATEDIFF(f.FollowUp_Completed_Date, f.FollowUp_Due_Date)),
        2
    ) AS Avg_Days_Late
FROM followups f
JOIN applications a
    ON f.Application_ID = a.Application_ID
WHERE f.FollowUp_Status = 'Completed'
AND f.FollowUp_Completed_Date > f.FollowUp_Due_Date
GROUP BY a.Current_Department
ORDER BY Late_Completed_FollowUps DESC;

SELECT
    Current_Department,
    COUNT(*) AS Total_Applications,
    SUM(Drop_Off_Flag = 'Yes') AS Total_DropOffs,
    ROUND(
        SUM(Drop_Off_Flag = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS DropOff_Rate_Percent
FROM applications
GROUP BY Current_Department
ORDER BY DropOff_Rate_Percent DESC;

SELECT
    a.Current_Department,
    d.Document_Status,
    COUNT(*) AS Total_Applications
FROM applications a
JOIN documents d
    ON a.Application_ID = d.Application_ID
GROUP BY
    a.Current_Department,
    d.Document_Status
ORDER BY
    a.Current_Department,
    Total_Applications DESC;
    
    SELECT
    a.Current_Department,
    v.Verification_Outcome,
    COUNT(*) AS Total_Verifications
FROM applications a
JOIN verification v
    ON a.Application_ID = v.Application_ID
GROUP BY
    a.Current_Department,
    v.Verification_Outcome
ORDER BY
    a.Current_Department,
    Total_Verifications DESC;
    
    SELECT
    Current_Department,
    COUNT(*) AS Total_Applications,
    SUM(Application_Status = 'Onboarding Completed') AS Completed_Applications,
    ROUND(
        SUM(Application_Status = 'Onboarding Completed') * 100.0 / COUNT(*),
        2
    ) AS Completion_Rate_Percent
FROM applications
GROUP BY Current_Department
ORDER BY Completion_Rate_Percent DESC;

SELECT
    c.Customer_Type,
    COUNT(*) AS Total_Applications,
    SUM(a.Application_Status = 'Onboarding Completed') AS Completed_Applications,
    ROUND(
        SUM(a.Application_Status = 'Onboarding Completed') * 100.0 / COUNT(*),
        2
    ) AS Completion_Rate_Percent
FROM applications a
JOIN customers c
    ON a.Customer_ID = c.Customer_ID
GROUP BY c.Customer_Type
ORDER BY Completion_Rate_Percent DESC;

SELECT
    c.Customer_Type,
    COUNT(*) AS Total_Applications,
    SUM(a.Drop_Off_Flag = 'Yes') AS Total_Drop_Offs,
    ROUND(
        SUM(a.Drop_Off_Flag = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS Drop_Off_Rate_Percent
FROM applications a
JOIN customers c
    ON a.Customer_ID = c.Customer_ID
GROUP BY c.Customer_Type
ORDER BY Drop_Off_Rate_Percent DESC;

SELECT
    c.Customer_Type,
    d.Document_Status,
    COUNT(*) AS Total_Applications
FROM customers c
JOIN applications a
    ON c.Customer_ID = a.Customer_ID
JOIN documents d
    ON a.Application_ID = d.Application_ID
GROUP BY
    c.Customer_Type,
    d.Document_Status
ORDER BY
    c.Customer_Type,
    Total_Applications DESC;
    
    SELECT
    c.Customer_Type,
    v.Verification_Outcome,
    COUNT(*) AS Total_Verifications
FROM customers c
JOIN applications a
    ON c.Customer_ID = a.Customer_ID
JOIN verification v
    ON a.Application_ID = v.Application_ID
GROUP BY
    c.Customer_Type,
    v.Verification_Outcome
ORDER BY
    c.Customer_Type,
    Total_Verifications DESC;
    
    SELECT
    c.Customer_Type,
    f.FollowUp_Status,
    COUNT(*) AS Total_Followups
FROM customers c
JOIN applications a
    ON c.Customer_ID = a.Customer_ID
JOIN followups f
    ON a.Application_ID = f.Application_ID
GROUP BY
    c.Customer_Type,
    f.FollowUp_Status
ORDER BY
    c.Customer_Type,
    Total_Followups DESC;
    
    SELECT
    c.Customer_Type,
    COUNT(*) AS Total_Followups,
    SUM(f.Customer_Response_Received = 'Yes') AS Responses_Received,
    ROUND(
        SUM(f.Customer_Response_Received = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS Response_Rate_Percent
FROM customers c
JOIN applications a
    ON c.Customer_ID = a.Customer_ID
JOIN followups f
    ON a.Application_ID = f.Application_ID
GROUP BY c.Customer_Type
ORDER BY Response_Rate_Percent DESC;

SELECT
    c.Customer_Type,
    f.Escalation_Flag,
    COUNT(*) AS Total_Followups
FROM customers c
JOIN applications a
    ON c.Customer_ID = a.Customer_ID
JOIN followups f
    ON a.Application_ID = f.Application_ID
GROUP BY
    c.Customer_Type,
    f.Escalation_Flag
ORDER BY
    c.Customer_Type,
    Total_Followups DESC;
    
    SELECT
    c.Customer_Type,
    f.Escalation_Flag,
    COUNT(*) AS Overdue_Followups
FROM customers c
JOIN applications a
    ON c.Customer_ID = a.Customer_ID
JOIN followups f
    ON a.Application_ID = f.Application_ID
WHERE f.FollowUp_Status = 'Overdue'
GROUP BY
    c.Customer_Type,
    f.Escalation_Flag
ORDER BY
    c.Customer_Type,
    Overdue_Followups DESC;
   SELECT
    c.Customer_Type,
    COUNT(*) AS Completed_Followups,
    ROUND(
        AVG(DATEDIFF(f.FollowUp_Completion_Date, f.FollowUp_Date)),
        2
    ) AS Avg_Completion_Days
FROM customers c
JOIN applications a
    ON c.Customer_ID = a.Customer_ID
JOIN followups f
    ON a.Application_ID = f.Application_ID
WHERE f.FollowUp_Status = 'Completed'
GROUP BY c.Customer_Type
ORDER BY Avg_Completion_Days;

DESCRIBE followups;

SELECT
    c.Customer_Type,
    COUNT(*) AS Completed_Followups,
    ROUND(
        AVG(DATEDIFF(f.FollowUp_Completed_Date, f.FollowUp_Created_Date)),
        2
    ) AS Avg_Completion_Days
FROM customers c
JOIN applications a
    ON c.Customer_ID = a.Customer_ID
JOIN followups f
    ON a.Application_ID = f.Application_ID
WHERE f.FollowUp_Status = 'Completed'
GROUP BY c.Customer_Type
ORDER BY Avg_Completion_Days;

SELECT
    c.Customer_Type,
    COUNT(*) AS Late_Completed_Followups,
    ROUND(
        AVG(DATEDIFF(f.FollowUp_Completed_Date, f.FollowUp_Due_Date)),
        2
    ) AS Avg_Days_Late
FROM customers c
JOIN applications a
    ON c.Customer_ID = a.Customer_ID
JOIN followups f
    ON a.Application_ID = f.Application_ID
WHERE f.FollowUp_Status = 'Completed'
    AND f.FollowUp_Completed_Date > f.FollowUp_Due_Date
GROUP BY c.Customer_Type
ORDER BY Avg_Days_Late DESC;

SELECT
    c.Customer_Type,
    COUNT(*) AS Completed_Followups,
    SUM(f.FollowUp_Completed_Date <= f.FollowUp_Due_Date) AS On_Time_Followups,
    SUM(f.FollowUp_Completed_Date > f.FollowUp_Due_Date) AS Late_Followups,
    ROUND(
        SUM(f.FollowUp_Completed_Date > f.FollowUp_Due_Date) * 100.0 / COUNT(*),
        2
    ) AS Late_Rate_Percent
FROM customers c
JOIN applications a
    ON c.Customer_ID = a.Customer_ID
JOIN followups f
    ON a.Application_ID = f.Application_ID
WHERE f.FollowUp_Status = 'Completed'
GROUP BY c.Customer_Type
ORDER BY Late_Rate_Percent DESC;

SELECT
    c.Customer_Type,
    f.FollowUp_Channel,
    COUNT(*) AS Total_Followups
FROM customers c
JOIN applications a
    ON c.Customer_ID = a.Customer_ID
JOIN followups f
    ON a.Application_ID = f.Application_ID
GROUP BY
    c.Customer_Type,
    f.FollowUp_Channel
ORDER BY
    c.Customer_Type,
    Total_Followups DESC;
    
    SELECT
    c.Customer_Type,
    f.FollowUp_Channel,
    COUNT(*) AS Total_Followups,
    SUM(f.Customer_Response_Received = 'Yes') AS Responses_Received,
    ROUND(
        SUM(f.Customer_Response_Received = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS Response_Rate_Percent
FROM customers c
JOIN applications a
    ON c.Customer_ID = a.Customer_ID
JOIN followups f
    ON a.Application_ID = f.Application_ID
GROUP BY
    c.Customer_Type,
    f.FollowUp_Channel
ORDER BY
    c.Customer_Type,
    Response_Rate_Percent DESC;
    
    SELECT
    c.Customer_Type,
    a.Application_Priority,
    f.FollowUp_Status,
    COUNT(*) AS Total_Followups
FROM customers c
JOIN applications a
    ON c.Customer_ID = a.Customer_ID
JOIN followups f
    ON a.Application_ID = f.Application_ID
GROUP BY
    c.Customer_Type,
    a.Application_Priority,
    f.FollowUp_Status
ORDER BY
    c.Customer_Type,
    a.Application_Priority,
    Total_Followups DESC;
    
    SELECT
    a.Application_Priority,
    COUNT(*) AS Total_Followups,
    SUM(f.FollowUp_Status = 'Overdue') AS Overdue_Followups,
    ROUND(
        SUM(f.FollowUp_Status = 'Overdue') * 100.0 / COUNT(*),
        2
    ) AS Overdue_Rate_Percent
FROM applications a
JOIN customers c
    ON a.Customer_ID = c.Customer_ID
JOIN followups f
    ON a.Application_ID = f.Application_ID
WHERE c.Customer_Type = 'Prospect'
GROUP BY a.Application_Priority
ORDER BY Overdue_Rate_Percent DESC;

SELECT
    a.Application_Priority,
    COUNT(*) AS Total_Followups,
    SUM(f.Customer_Response_Received = 'Yes') AS Responses_Received,
    ROUND(
        SUM(f.Customer_Response_Received = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS Response_Rate_Percent
FROM applications a
JOIN customers c
    ON a.Customer_ID = c.Customer_ID
JOIN followups f
    ON a.Application_ID = f.Application_ID
WHERE c.Customer_Type = 'Prospect'
GROUP BY a.Application_Priority
ORDER BY Response_Rate_Percent DESC;

SELECT
    a.Application_Priority,
    COUNT(*) AS Total_Overdue_Followups,
    SUM(f.Escalation_Flag = 'Yes') AS Escalated_Followups,
    ROUND(
        SUM(f.Escalation_Flag = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS Escalation_Rate_Percent
FROM applications a
JOIN customers c
    ON a.Customer_ID = c.Customer_ID
JOIN followups f
    ON a.Application_ID = f.Application_ID
WHERE c.Customer_Type = 'Prospect'
    AND f.FollowUp_Status = 'Overdue'
GROUP BY a.Application_Priority
ORDER BY Escalation_Rate_Percent DESC;

SELECT
    f.FollowUp_Status,
    COUNT(*) AS Total_Followups
FROM customers c
JOIN applications a
    ON c.Customer_ID = a.Customer_ID
JOIN followups f
    ON a.Application_ID = f.Application_ID
WHERE c.Customer_Type = 'Prospect'
    AND a.Application_Priority = 'High'
GROUP BY f.FollowUp_Status
ORDER BY Total_Followups DESC;

SELECT
    f.Escalation_Flag,
    COUNT(*) AS Total_Overdue_Followups
FROM customers c
JOIN applications a
    ON c.Customer_ID = a.Customer_ID
JOIN followups f
    ON a.Application_ID = f.Application_ID
WHERE c.Customer_Type = 'Prospect'
    AND a.Application_Priority = 'High'
    AND f.FollowUp_Status = 'Overdue'
GROUP BY f.Escalation_Flag
ORDER BY Total_Overdue_Followups DESC;

SELECT
    d.Document_Status,
    a.Drop_Off_Reason,
    COUNT(*) AS Total_Drop_Offs
FROM applications a
JOIN customers c
    ON a.Customer_ID = c.Customer_ID
JOIN documents d
    ON a.Application_ID = d.Application_ID
WHERE c.Customer_Type = 'Prospect'
    AND a.Drop_Off_Flag = 'Yes'
GROUP BY
    d.Document_Status,
    a.Drop_Off_Reason
ORDER BY Total_Drop_Offs DESC;

SELECT
    d.Document_Status,
    v.Verification_Outcome,
    COUNT(*) AS Total_Applications
FROM customers c
JOIN applications a
    ON c.Customer_ID = a.Customer_ID
JOIN documents d
    ON a.Application_ID = d.Application_ID
JOIN verification v
    ON a.Application_ID = v.Application_ID
WHERE c.Customer_Type = 'Prospect'
GROUP BY
    d.Document_Status,
    v.Verification_Outcome
ORDER BY
    d.Document_Status,
    Total_Applications DESC;
    
    SELECT
    a.Application_Priority,
    COUNT(*) AS Total_Applications,
    SUM(a.Drop_Off_Flag = 'Yes') AS Total_Drop_Offs,
    ROUND(
        SUM(a.Drop_Off_Flag = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS Drop_Off_Rate_Percent
FROM applications a
JOIN customers c
    ON a.Customer_ID = c.Customer_ID
WHERE c.Customer_Type = 'Prospect'
GROUP BY a.Application_Priority
ORDER BY Drop_Off_Rate_Percent DESC;

SELECT
    a.Application_Priority,
    a.Application_Status,
    COUNT(*) AS Total_Applications
FROM applications a
JOIN customers c
    ON a.Customer_ID = c.Customer_ID
WHERE c.Customer_Type = 'Prospect'
GROUP BY
    a.Application_Priority,
    a.Application_Status
ORDER BY
    a.Application_Priority,
    Total_Applications DESC;
    
    SELECT
    a.Application_Priority,
    v.Verification_Outcome,
    COUNT(*) AS Total_Verifications
FROM applications a
JOIN customers c
    ON a.Customer_ID = c.Customer_ID
JOIN verification v
    ON a.Application_ID = v.Application_ID
WHERE c.Customer_Type = 'Prospect'
GROUP BY
    a.Application_Priority,
    v.Verification_Outcome
ORDER BY
    a.Application_Priority,
    Total_Verifications DESC;
    
    SELECT
    a.Application_Priority,
    d.Document_Status,
    COUNT(*) AS Total_Applications
FROM applications a
JOIN customers c
    ON a.Customer_ID = c.Customer_ID
JOIN documents d
    ON a.Application_ID = d.Application_ID
WHERE c.Customer_Type = 'Prospect'
GROUP BY
    a.Application_Priority,
    d.Document_Status
ORDER BY
    a.Application_Priority,
    Total_Applications DESC;
    
    SELECT
    a.Application_Status,
    f.FollowUp_Status,
    COUNT(*) AS Total_Followups
FROM applications a
JOIN customers c
    ON a.Customer_ID = c.Customer_ID
JOIN followups f
    ON a.Application_ID = f.Application_ID
WHERE c.Customer_Type = 'Prospect'
GROUP BY
    a.Application_Status,
    f.FollowUp_Status
ORDER BY
    a.Application_Status,
    Total_Followups DESC;
    
    SELECT
    a.Application_Status,
    COUNT(*) AS Total_Applications,
    SUM(f.FollowUp_Status = 'Overdue') AS Overdue_Followups,
    ROUND(
        SUM(f.FollowUp_Status = 'Overdue') * 100.0 / COUNT(*),
        2
    ) AS Overdue_Rate_Percent
FROM applications a
JOIN customers c
    ON a.Customer_ID = c.Customer_ID
JOIN followups f
    ON a.Application_ID = f.Application_ID
WHERE c.Customer_Type = 'Prospect'
GROUP BY a.Application_Status
ORDER BY Overdue_Rate_Percent DESC;

SELECT
    a.Application_Status,
    COUNT(*) AS Total_Applications,
    SUM(f.FollowUp_Status = 'Completed') AS Completed_Followups,
    ROUND(
        SUM(f.FollowUp_Status = 'Completed') * 100.0 / COUNT(*),
        2
    ) AS Completion_Rate_Percent
FROM applications a
JOIN customers c
    ON a.Customer_ID = c.Customer_ID
JOIN followups f
    ON a.Application_ID = f.Application_ID
WHERE c.Customer_Type = 'Prospect'
GROUP BY a.Application_Status
ORDER BY Completion_Rate_Percent DESC;

SELECT
    FollowUp_Status,
    COUNT(*) AS Total_Followups,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM followups f
        JOIN applications a
            ON f.Application_ID = a.Application_ID
        JOIN customers c
            ON a.Customer_ID = c.Customer_ID
        WHERE c.Customer_Type = 'Prospect'),
        2
    ) AS Percentage
FROM followups f
JOIN applications a
    ON f.Application_ID = a.Application_ID
JOIN customers c
    ON a.Customer_ID = c.Customer_ID
WHERE c.Customer_Type = 'Prospect'
GROUP BY FollowUp_Status
ORDER BY Total_Followups DESC;

SELECT
    Escalation_Flag,
    COUNT(*) AS Total_Overdue,
    ROUND(
        COUNT(*) * 100.0 / (
            SELECT COUNT(*)
            FROM followups f
            JOIN applications a
                ON f.Application_ID = a.Application_ID
            JOIN customers c
                ON a.Customer_ID = c.Customer_ID
            WHERE c.Customer_Type = 'Prospect'
              AND f.FollowUp_Status = 'Overdue'
        ),
        2
    ) AS Percentage
FROM followups f
JOIN applications a
    ON f.Application_ID = a.Application_ID
JOIN customers c
    ON a.Customer_ID = c.Customer_ID
WHERE c.Customer_Type = 'Prospect'
  AND f.FollowUp_Status = 'Overdue'
GROUP BY Escalation_Flag
ORDER BY Total_Overdue DESC;

SELECT
    a.Application_Priority,
    f.Escalation_Flag,
    COUNT(*) AS Total_Overdue,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (
            PARTITION BY a.Application_Priority
        ),
        2
    ) AS Percentage
FROM applications a
JOIN customers c
    ON a.Customer_ID = c.Customer_ID
JOIN followups f
    ON a.Application_ID = f.Application_ID
WHERE c.Customer_Type = 'Prospect'
  AND f.FollowUp_Status = 'Overdue'
GROUP BY
    a.Application_Priority,
    f.Escalation_Flag
ORDER BY
    a.Application_Priority,
    Total_Overdue DESC;
    
    SELECT
    a.Application_Priority,
    COUNT(*) AS Total_Applications,
    SUM(a.Drop_Off_Flag = 'Yes') AS Drop_Offs,
    SUM(a.Application_Status = 'Onboarding Completed') AS Completed_Applications,
    SUM(f.FollowUp_Status = 'Overdue') AS Overdue_Followups,
    SUM(f.FollowUp_Status = 'Pending') AS Pending_Followups,
    SUM(f.FollowUp_Status = 'Completed') AS Completed_Followups
FROM applications a
JOIN customers c
    ON a.Customer_ID = c.Customer_ID
JOIN followups f
    ON a.Application_ID = f.Application_ID
WHERE c.Customer_Type = 'Prospect'
GROUP BY a.Application_Priority
ORDER BY a.Application_Priority;