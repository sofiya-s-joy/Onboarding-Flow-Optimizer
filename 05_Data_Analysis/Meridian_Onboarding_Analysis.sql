CREATE DATABASE meridian_onboarding;
USE meridian_onboarding;
SELECT DATABASE();
CREATE TABLE customers (
    Customer_ID VARCHAR(10) PRIMARY KEY,
    Customer_Name VARCHAR(100),
    Customer_Type VARCHAR(20),
    Industry VARCHAR(50),
    Company_Size INT,
    Billing_City VARCHAR(50),
    Billing_State VARCHAR(50),
    Billing_Country VARCHAR(50),
    Phone VARCHAR(25),
    Website VARCHAR(100),
    Account_Status VARCHAR(20),
    Created_Date DATE
);
DESCRIBE customers;

CREATE TABLE applications (
    Application_ID VARCHAR(10) PRIMARY KEY,
    Customer_ID VARCHAR(10) NOT NULL,
    Submission_Date DATE,
    Application_Status VARCHAR(60),
    Current_Department VARCHAR(20),
    Application_Priority VARCHAR(20),
    Dept_A_Start_Date DATE,
    Dept_A_End_Date DATE,
    Dept_B_Start_Date DATE,
    Dept_B_End_Date DATE,
    Dept_C_Start_Date DATE,
    Dept_C_End_Date DATE,
    Target_Completion_Date DATE,
    Onboarding_Completion_Date DATE,
    Drop_Off_Flag VARCHAR(5),
    Drop_Off_Date DATE,
    Drop_Off_Reason VARCHAR(150),
    Last_Updated_Date DATE,
    FOREIGN KEY (Customer_ID)
        REFERENCES customers(Customer_ID)
);

DESCRIBE applications;

CREATE TABLE documents (
    Document_Packet_ID VARCHAR(10) PRIMARY KEY,
    Application_ID VARCHAR(10) NOT NULL,
    Customer_ID VARCHAR(10) NOT NULL,
    Required_Document_Count INT,
    Initially_Submitted_Count INT,
    Missing_Document_Count INT,
    Initial_Completeness_Status VARCHAR(20),
    Resubmission_Count INT,
    First_Submission_Date DATE,
    Latest_Submission_Date DATE,
    Document_Status VARCHAR(30),
    Verification_Ready_Flag VARCHAR(5),
    Correction_Reason VARCHAR(150),
    Last_Updated_Date DATE,
    FOREIGN KEY (Application_ID)
        REFERENCES applications(Application_ID),
    FOREIGN KEY (Customer_ID)
        REFERENCES customers(Customer_ID)
);

CREATE TABLE verification (
    Verification_ID VARCHAR(10) PRIMARY KEY,
    Application_ID VARCHAR(10) NOT NULL,
    Customer_ID VARCHAR(10) NOT NULL,
    Document_Packet_ID VARCHAR(10) NOT NULL,
    Verification_Start_Date DATE,
    Verification_Completion_Date DATE,
    Verification_Status VARCHAR(30),
    Verification_Outcome VARCHAR(40),
    Verification_Type VARCHAR(30),
    Verification_Officer_ID VARCHAR(10),
    Error_Flag VARCHAR(5),
    Error_Category VARCHAR(100),
    Additional_Review_Flag VARCHAR(5),
    Review_Reason VARCHAR(150),
    Last_Updated_Date DATE,
    FOREIGN KEY (Application_ID)
        REFERENCES applications(Application_ID),
    FOREIGN KEY (Customer_ID)
        REFERENCES customers(Customer_ID),
    FOREIGN KEY (Document_Packet_ID)
        REFERENCES documents(Document_Packet_ID)
);

CREATE TABLE followups (
    FollowUp_ID VARCHAR(10) PRIMARY KEY,
    Application_ID VARCHAR(10) NOT NULL,
    Customer_ID VARCHAR(10) NOT NULL,
    FollowUp_Owner_ID VARCHAR(10),
    FollowUp_Created_Date DATE,
    FollowUp_Due_Date DATE,
    FollowUp_Completed_Date DATE,
    FollowUp_Status VARCHAR(20),
    FollowUp_Channel VARCHAR(20),
    FollowUp_Purpose VARCHAR(100),
    FollowUp_Outcome VARCHAR(150),
    Escalation_Flag VARCHAR(5),
    Next_Action_Date DATE,
    Last_Updated_Date DATE,
    Customer_Response_Received VARCHAR(5),
    FOREIGN KEY (Application_ID)
        REFERENCES applications(Application_ID),
    FOREIGN KEY (Customer_ID)
        REFERENCES customers(Customer_ID)
);

SHOW TABLES;

USE meridian_onboarding;
SELECT DATABASE();
USE meridian_onboarding;

SHOW VARIABLES LIKE 'secure_file_priv';

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/application.csv'
INTO TABLE applications
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

SELECT @@SESSION.sql_mode;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/application.csv'
INTO TABLE applications
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    Application_ID,
    Customer_ID,
    Submission_Date,
    Application_Status,
    Current_Department,
    Application_Priority,
    Dept_A_Start_Date,
    Dept_A_End_Date,
    Dept_B_Start_Date,
    Dept_B_End_Date,
    Dept_C_Start_Date,
    Dept_C_End_Date,
    Target_Completion_Date,
    @completion_date,
    Drop_Off_Flag,
    @drop_off_date,
    Drop_Off_Reason,
    Last_Updated_Date
)
SET
    Onboarding_Completion_Date = NULLIF(@completion_date, ''),
    Drop_Off_Date = NULLIF(@drop_off_date, '');
    
    LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/application.csv'
INTO TABLE applications
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    Application_ID,
    Customer_ID,
    @Submission_Date,
    Application_Status,
    Current_Department,
    Application_Priority,
    @Dept_A_Start_Date,
    @Dept_A_End_Date,
    @Dept_B_Start_Date,
    @Dept_B_End_Date,
    @Dept_C_Start_Date,
    @Dept_C_End_Date,
    @Target_Completion_Date,
    @Completion_Date,
    Drop_Off_Flag,
    @Drop_Off_Date,
    Drop_Off_Reason,
    @Last_Updated_Date
)
SET
    Submission_Date = NULLIF(@Submission_Date, ''),
    Dept_A_Start_Date = NULLIF(@Dept_A_Start_Date, ''),
    Dept_A_End_Date = NULLIF(@Dept_A_End_Date, ''),
    Dept_B_Start_Date = NULLIF(@Dept_B_Start_Date, ''),
    Dept_B_End_Date = NULLIF(@Dept_B_End_Date, ''),
    Dept_C_Start_Date = NULLIF(@Dept_C_Start_Date, ''),
    Dept_C_End_Date = NULLIF(@Dept_C_End_Date, ''),
    Target_Completion_Date = NULLIF(@Target_Completion_Date, ''),
    Onboarding_Completion_Date = NULLIF(@Completion_Date, ''),
    Drop_Off_Date = NULLIF(@Drop_Off_Date, ''),
    Last_Updated_Date = NULLIF(@Last_Updated_Date, '');
    
    SELECT COUNT(*) AS Total_Applications
FROM applications;

SELECT COUNT(*) AS Total_Documents
FROM documents;


LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/documents.csv'
INTO TABLE documents
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    Document_Packet_ID,
    Application_ID,
    Customer_ID,
    Required_Document_Count,
    Initially_Submitted_Count,
    Missing_Document_Count,
    Initial_Completeness_Status,
    Resubmission_Count,
    @First_Submission_Date,
    @Latest_Submission_Date,
    Document_Status,
    Verification_Ready_Flag,
    Correction_Reason,
    @Last_Updated_Date
)
SET
    First_Submission_Date = NULLIF(@First_Submission_Date, ''),
    Latest_Submission_Date = NULLIF(@Latest_Submission_Date, ''),
    Last_Updated_Date = NULLIF(@Last_Updated_Date, '');
    
    SELECT COUNT(*) AS Total_Verification
FROM verification;


LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/verification.csv'
INTO TABLE verification
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    Verification_ID,
    Application_ID,
    Customer_ID,
    Document_Packet_ID,
    @Verification_Start_Date,
    @Verification_Completion_Date,
    Verification_Status,
    Verification_Outcome,
    Verification_Type,
    Verification_Officer_ID,
    Error_Flag,
    Error_Category,
    Additional_Review_Flag,
    Review_Reason,
    @Last_Updated_Date
)
SET
    Verification_Start_Date = NULLIF(@Verification_Start_Date, ''),
    Verification_Completion_Date = NULLIF(@Verification_Completion_Date, ''),
    Last_Updated_Date = NULLIF(@Last_Updated_Date, '');
    
    SELECT COUNT(*) AS Total_FollowUps
FROM followups;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/followup.csv'
INTO TABLE followups
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    FollowUp_ID,
    Application_ID,
    Customer_ID,
    FollowUp_Owner_ID,
    @FollowUp_Created_Date,
    @FollowUp_Due_Date,
    @FollowUp_Completed_Date,
    FollowUp_Status,
    FollowUp_Channel,
    FollowUp_Purpose,
    FollowUp_Outcome,
    Escalation_Flag,
    @Next_Action_Date,
    @Last_Updated_Date,
    Customer_Response_Received
)
SET
    FollowUp_Created_Date = NULLIF(@FollowUp_Created_Date, ''),
    FollowUp_Due_Date = NULLIF(@FollowUp_Due_Date, ''),
    FollowUp_Completed_Date = NULLIF(@FollowUp_Completed_Date, ''),
    Next_Action_Date = NULLIF(@Next_Action_Date, ''),
    Last_Updated_Date = NULLIF(@Last_Updated_Date, '');
    
    
    SELECT 'customers' AS Table_Name, COUNT(*) AS Total_Records FROM customers
UNION ALL
SELECT 'applications', COUNT(*) FROM applications
UNION ALL
SELECT 'documents', COUNT(*) FROM documents
UNION ALL
SELECT 'verification', COUNT(*) FROM verification
UNION ALL
SELECT 'followups', COUNT(*) FROM followups;

SELECT
    COUNT(*) AS Total_Applications,
    COUNT(c.Customer_ID) AS Matched_Customers
FROM applications a
LEFT JOIN customers c
    ON a.Customer_ID = c.Customer_ID;
    
    SELECT
    COUNT(*) AS Total_Documents,
    COUNT(a.Application_ID) AS Matched_Applications,
    COUNT(c.Customer_ID) AS Matched_Customers
FROM documents d
LEFT JOIN applications a
    ON d.Application_ID = a.Application_ID
LEFT JOIN customers c
    ON d.Customer_ID = c.Customer_ID;
    
    SELECT
    COUNT(*) AS Total_Verifications,
    COUNT(a.Application_ID) AS Matched_Applications,
    COUNT(c.Customer_ID) AS Matched_Customers,
    COUNT(d.Document_Packet_ID) AS Matched_Documents
FROM verification v
LEFT JOIN applications a
    ON v.Application_ID = a.Application_ID
LEFT JOIN customers c
    ON v.Customer_ID = c.Customer_ID
LEFT JOIN documents d
    ON v.Document_Packet_ID = d.Document_Packet_ID;
    
    SELECT
    COUNT(*) AS Total_FollowUps,
    COUNT(a.Application_ID) AS Matched_Applications,
    COUNT(c.Customer_ID) AS Matched_Customers
FROM followups f
LEFT JOIN applications a
    ON f.Application_ID = a.Application_ID
LEFT JOIN customers c
    ON f.Customer_ID = c.Customer_ID;