# Meridian Onboarding Flow Optimizer
## Salesforce Object & Field Mapping Specification

**Project:** Meridian Business Solutions  
**Phase:** 06 – Salesforce CRM  
**Document:** Salesforce Object and Field Mapping  
**Version:** 1.0  
**Status:** Proposed CRM Design

---

## 1. Purpose

This document defines how the five Meridian onboarding CSV datasets will map to Salesforce objects and fields.

It specifies:
- Salesforce standard and custom objects
- CSV-to-Salesforce field mappings
- Field data types and required status
- Picklist values
- Data transformations
- External IDs and lookup relationships
- Validation rules
- Data Loader import sequence

The design is based on the synthetic Meridian onboarding dataset containing 500 records across five CSV files and 74 columns.

## 2. Proposed Salesforce Object Architecture

| Dataset | Salesforce object | Object type |
|---|---|---|
| Customers | Account | Standard |
| Applications | Onboarding_Application__c | Custom |
| Documents | Document_Packet__c | Custom |
| Verification | Verification__c | Custom |
| Follow-ups | Follow_Up__c | Custom |

Contact is a standard Salesforce object available for future individual contact records. The current dataset does not contain separate contact names or contact-specific email addresses, so Contact imports are outside the current scope.

## 3. Account – Customer Mapping

**Source file:** `customers.csv`  
**Salesforce object:** Account

| CSV column | Salesforce field API name | Data type | Required |
|---|---|---|---|
| Customer_ID | Customer_ID__c | Text, External ID, Unique | Yes |
| Customer_Name | Name | Text | Yes |
| Customer_Type | Customer_Type__c | Picklist | Yes |
| Industry | Industry | Standard Picklist | Yes |
| Company_Size | Company_Size__c | Number | Yes |
| Billing_City | BillingCity | Text | Yes |
| Billing_State | BillingState | Text | Yes |
| Billing_Country | BillingCountry | Text | Yes |
| Phone | Phone | Phone | No |
| Website | Website | URL | No |
| Account_Status | Account_Status__c | Picklist | Yes |
| Created_Date | Created_Date__c | Date | Yes |

### Account picklist values

**Customer_Type__c**
- Customer
- Prospect

**Industry**
- Construction
- Education
- Financial Services
- Healthcare
- Manufacturing
- Retail
- Technology

**Account_Status__c**
- Active
- Inactive
- Pending

The standard Industry picklist must be checked and configured to accept all source values before import.

## 4. Onboarding Application Mapping

**Source file:** `application.csv`  
**Salesforce object:** Onboarding_Application__c  
**Parent relationship:** Account

| CSV column | Salesforce field API name | Data type | Required |
|---|---|---|---|
| Application_ID | Application_ID__c | Text, External ID, Unique | Yes |
| Customer_ID | Account__c | Lookup(Account) | Yes |
| Submission_Date | Submission_Date__c | Date | Yes |
| Application_Status | Application_Status__c | Picklist | Yes |
| Current_Department | Current_Department__c | Picklist | Yes |
| Application_Priority | Application_Priority__c | Picklist | Yes |
| Dept_A_Start_Date | Dept_A_Start_Date__c | Date | No |
| Dept_A_End_Date | Dept_A_End_Date__c | Date | No |
| Dept_B_Start_Date | Dept_B_Start_Date__c | Date | No |
| Dept_B_End_Date | Dept_B_End_Date__c | Date | No |
| Dept_C_Start_Date | Dept_C_Start_Date__c | Date | No |
| Dept_C_End_Date | Dept_C_End_Date__c | Date | No |
| Target_Completion_Date | Target_Completion_Date__c | Date | Yes |
| Onboarding_Completion_Date | Onboarding_Completion_Date__c | Date | No |
| Drop_Off_Flag | Drop_Off_Flag__c | Checkbox | Yes |
| Drop_Off_Date | Drop_Off_Date__c | Date | No |
| Drop_Off_Reason | Drop_Off_Reason__c | Picklist | No |
| Last_Updated_Date | Last_Updated_Date__c | Date | Yes |

### Application picklist values

**Application_Status__c**
- Additional Review Required
- Correction Required – Customer Action Required
- Incomplete – Documents Pending
- Onboarding Completed
- Pending Onboarding
- Under Verification
- Verification Rejected

**Current_Department__c**
- Department A
- Department B
- Department C

**Application_Priority__c**
- High
- Medium
- Normal

**Drop_Off_Reason__c**
- Customer did not submit corrected documents
- Customer withdrew after document request
- No response to document request

**Drop_Off_Flag__c:** Checkbox, converted from Yes/No.

## 5. Document Packet Mapping

**Source file:** `documents.csv`  
**Salesforce object:** Document_Packet__c

| CSV column | Salesforce field API name | Data type | Required |
|---|---|---|---|
| Document_Packet_ID | Document_Packet_ID__c | Text, External ID, Unique | Yes |
| Application_ID | Onboarding_Application__c | Lookup(Onboarding Application) | Yes |
| Customer_ID | Account__c | Lookup(Account) | Yes |
| Required_Document_Count | Required_Document_Count__c | Number | Yes |
| Initially_Submitted_Count | Initially_Submitted_Count__c | Number | Yes |
| Missing_Document_Count | Missing_Document_Count__c | Number | Yes |
| Initial_Completeness_Status | Initial_Completeness_Status__c | Picklist | Yes |
| Resubmission_Count | Resubmission_Count__c | Number | Yes |
| First_Submission_Date | First_Submission_Date__c | Date | Yes |
| Latest_Submission_Date | Latest_Submission_Date__c | Date | Yes |
| Document_Status | Document_Status__c | Picklist | Yes |
| Verification_Ready_Flag | Verification_Ready__c | Checkbox | Yes |
| Correction_Reason | Correction_Reason__c | Long Text Area | No |
| Last_Updated_Date | Last_Updated_Date__c | Date | Yes |

### Document Packet picklist values

**Initial_Completeness_Status__c**
- Complete
- Incomplete

**Document_Status__c**
- Complete
- Correction Required
- Incomplete

**Verification_Ready__c:** Checkbox, converted from Yes/No.

Correction Reason is stored as text to preserve the original explanations and variations in wording.

## 6. Verification Mapping

**Source file:** `verification.csv`  
**Salesforce object:** Verification__c

| CSV column | Salesforce field API name | Data type | Required |
|---|---|---|---|
| Verification_ID | Verification_ID__c | Text, External ID, Unique | Yes |
| Application_ID | Onboarding_Application__c | Lookup(Onboarding Application) | Yes |
| Customer_ID | Account__c | Lookup(Account) | Yes |
| Document_Packet_ID | Document_Packet__c | Lookup(Document Packet) | Yes |
| Verification_Start_Date | Verification_Start_Date__c | Date | No |
| Verification_Completion_Date | Verification_Completion_Date__c | Date | No |
| Verification_Status | Verification_Status__c | Picklist | Yes |
| Verification_Outcome | Verification_Outcome__c | Picklist | Yes |
| Verification_Type | Verification_Type__c | Picklist | Yes |
| Verification_Officer_ID | Verification_Officer_ID__c | Text | No |
| Error_Flag | Error_Flag__c | Checkbox | Yes |
| Error_Category | Error_Category__c | Text | No |
| Additional_Review_Flag | Additional_Review_Flag__c | Checkbox | Yes |
| Review_Reason | Review_Reason__c | Long Text Area | No |
| Last_Updated_Date | Last_Updated_Date__c | Date | Yes |

### Verification picklist values

**Verification_Status__c**
- Additional Review
- Completed
- In Progress
- Not Started

**Verification_Outcome__c**
- Approved
- Pending
- Pending Additional Review
- Rejected

**Verification_Type__c**
- Enhanced
- Standard

**Error_Flag__c:** Checkbox, converted from Yes/No.

**Additional_Review_Flag__c:** Checkbox, converted from Yes/No.

Error Category and Review Reason remain text fields to preserve source detail.

Verification Officer ID is stored as Text because no employee or Salesforce User reference dataset is currently available.

## 7. Follow-up Mapping

**Source file:** `followup.csv`  
**Salesforce object:** Follow_Up__c

| CSV column | Salesforce field API name | Data type | Required |
|---|---|---|---|
| FollowUp_ID | FollowUp_ID__c | Text, External ID, Unique | Yes |
| Application_ID | Onboarding_Application__c | Lookup(Onboarding Application) | Yes |
| Customer_ID | Account__c | Lookup(Account) | Yes |
| FollowUp_Owner_ID | FollowUp_Owner_ID__c | Text | Yes |
| FollowUp_Created_Date | FollowUp_Created_Date__c | Date | Yes |
| FollowUp_Due_Date | FollowUp_Due_Date__c | Date | Yes |
| FollowUp_Completed_Date | FollowUp_Completed_Date__c | Date | No |
| FollowUp_Status | FollowUp_Status__c | Picklist | Yes |
| FollowUp_Channel | FollowUp_Channel__c | Picklist | Yes |
| FollowUp_Purpose | FollowUp_Purpose__c | Text | Yes |
| FollowUp_Outcome | FollowUp_Outcome__c | Long Text Area | No |
| Escalation_Flag | Escalation_Flag__c | Checkbox | Yes |
| Next_Action_Date | Next_Action_Date__c | Date | No |
| Last_Updated_Date | Last_Updated_Date__c | Date | Yes |
| Customer_Response_Received | Customer_Response_Received__c | Checkbox | Yes |

### Follow-up picklist values

**FollowUp_Status__c**
- Completed
- Overdue
- Pending

**FollowUp_Channel__c**
- Email
- Phone

**Escalation_Flag__c:** Checkbox, converted from Yes/No.

**Customer_Response_Received__c:** Checkbox, converted from Yes/No.

Follow-up Owner ID remains Text until a valid employee-to-Salesforce-User mapping is available.

## 8. Relationship and External ID Design

The following relationships are proposed:

| Child object | Lookup field | Parent object | Matching external ID |
|---|---|---|---|
| Onboarding_Application__c | Account__c | Account | Customer_ID__c |
| Document_Packet__c | Onboarding_Application__c | Onboarding_Application__c | Application_ID__c |
| Document_Packet__c | Account__c | Account | Customer_ID__c |
| Verification__c | Onboarding_Application__c | Onboarding_Application__c | Application_ID__c |
| Verification__c | Account__c | Account | Customer_ID__c |
| Verification__c | Document_Packet__c | Document_Packet__c | Document_Packet_ID__c |
| Follow_Up__c | Onboarding_Application__c | Onboarding_Application__c | Application_ID__c |
| Follow_Up__c | Account__c | Account | Customer_ID__c |

All External ID fields must be created and configured as unique before importing related records.

For Data Loader relationship imports, use the appropriate parent relationship External ID column headers, for example:

- `Account__r:Customer_ID__c`
- `Onboarding_Application__r:Application_ID__c`
- `Document_Packet__r:Document_Packet_ID__c`

The exact relationship header must match the configured Salesforce relationship API name.

## 9. Data Transformation Rules

| Source data | Salesforce transformation |
|---|---|
| Yes | True for Checkbox fields |
| No | False for Checkbox fields |
| Blank optional dates | Null |
| YYYY-MM-DD dates | Preserve as Salesforce Date values |
| Customer_ID | Resolve Account lookup using Customer_ID__c |
| Application_ID | Resolve application lookup using Application_ID__c |
| Document_Packet_ID | Resolve document lookup using Document_Packet_ID__c |
| Blank text values | Import as blank/null according to field configuration |
| Picklist values | Match configured Salesforce values exactly |
| Numeric counts | Import as numeric values, not text |

Do not replace missing dates with artificial dates. Preserve missing values as null.

The source CSV headers may need to be changed to Salesforce field API names or relationship External ID headers in separate Data Loader import files.

## 10. Validation Rules

### Account
- Customer ID must be unique and populated.
- Account Name must be populated.
- Company Size must be greater than zero.
- Customer Type and Account Status must use approved picklist values.

### Onboarding Application
- Application ID must be unique and populated.
- Account lookup must resolve.
- Completion date must not precede submission date.
- Completed applications require a completion date.
- Drop-off records require a drop-off date and reason.

### Document Packet
- Document Packet ID must be unique.
