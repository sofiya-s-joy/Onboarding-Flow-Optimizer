# Meridian Testing and User Acceptance Testing Report

## Project: Meridian Onboarding Flow Optimizer

### 1. Testing Overview

This document records the testing and validation activities performed for the Meridian Onboarding Flow Optimizer project.

The purpose of testing is to evaluate whether the redesigned onboarding process, Salesforce CRM configuration, automated workflows, and supporting data behave according to the defined business requirements.

Testing focuses on identifying configuration issues, validating automation behaviour, checking data accuracy, and confirming that the proposed solution supports the intended business process.

### 2. Testing Objectives

The primary testing objectives are:

- Validate customer and application data integrity.
- Verify Salesforce CRM configuration and record relationships.
- Test automated notifications and workflow behaviour.
- Validate follow-up ownership and reminder processes.
- Confirm verification status updates and departmental coordination.
- Identify and document defects or unexpected behaviour.
- Evaluate whether the redesigned onboarding process meets business requirements.

### 3. Testing Scope

The testing scope includes:

#### 3.1 Data Validation
- Customer records
- Application records
- Document records
- Verification records
- Follow-up records

#### 3.2 Salesforce CRM Testing
- Salesforce object and field configuration
- Record creation and data imports
- Relationship and lookup field validation
- Automation configuration
- Flow execution and activation

#### 3.3 Process Testing
- Application tracking
- Document verification
- Verification status communication
- Follow-up assignment and monitoring
- Customer onboarding status updates

#### 3.4 User Acceptance Testing
- Validation of business requirements
- Review of expected versus actual outcomes
- Identification of remaining limitations


### 4. Testing Environment

The project uses the following tools and environments for testing and validation.

| Tool / Platform | Purpose |
|---|---|
| Salesforce CRM | CRM configuration, record management and automation testing |
| MySQL Workbench 8.0 CE | Database validation and SQL testing |
| MySQL Database | Storage and validation of onboarding datasets |
| Power BI Desktop | KPI validation and dashboard testing |
| LibreOffice | Supporting spreadsheet and documentation activities |
| CSV Files | Data import, mapping and migration validation |

#### 4.1 Test Dataset

The Meridian onboarding database contains five related datasets:

| Dataset | Record Count |
|---|---:|
| Customers | 100 |
| Applications | 100 |
| Documents | 100 |
| Verification | 100 |
| Follow-ups | 100 |
| Total | 500 |

#### 4.2 Testing Approach

The project follows a structured testing approach:

1. Verify data accuracy and record counts.
2. Validate CRM object and field configurations.
3. Test automation configurations and execution.
4. Compare expected results with actual results.
5. Record defects and corrective actions.
6. Perform final business requirement validation through UAT.

Testing results must be supported by observed outcomes and available evidence.


### 5. Test Case Register

The following test cases were used to validate the Meridian onboarding datasets and Power BI reporting outputs.

| Test ID | Test Scenario | Expected Result | Actual Result | Status |
|---|---|---|---|---|
| TC-001 | Validate customer record count | 100 records | 100 records | Passed |
| TC-002 | Validate application record count | 100 records | 100 records | Passed |
| TC-003 | Validate document record count | 100 records | 100 records | Passed |
| TC-004 | Validate verification record count | 100 records | 100 records | Passed |
| TC-005 | Validate follow-up record count | 100 records | 100 records | Passed |
| TC-006 | Validate application status distribution | Total of 100 applications | Total of 100 applications | Passed |
| TC-007 | Validate verification outcome distribution | Total of 100 records | Total of 100 records | Passed |
| TC-008 | Validate document verification readiness | Total of 100 records | Total of 100 records | Passed |
| TC-009 | Validate follow-up status distribution | Total of 100 records | Total of 100 records | Passed |
| TC-010 | Validate overdue follow-ups by channel | Total of 42 overdue records | 42 overdue records | Passed |

#### 5.1 Key Validation Results

- Customer, application, document, verification, and follow-up datasets each contain 100 records.
- Application status counts reconcile to 100.
- Verification outcomes reconcile to 100.
- Document readiness counts reconcile to 100.
- Follow-up statuses reconcile to 100.
- Overdue follow-ups by channel reconcile to 42.

#### 5.2 Validation Note

The above results reflect the data and dashboard checks completed during the project.

Salesforce automation execution and end-to-end notification tests will be documented separately using their observed results and supporting evidence.

### 6. Salesforce Automation Testing

Salesforce Flow Builder was used to configure automation supporting the Meridian onboarding process.

The automation testing focuses on record-triggered and scheduled workflow behaviour, verification status communication, and follow-up monitoring.

#### 6.1 Automation Test Scenarios

| Test ID | Test Scenario | Expected Result | Actual Result | Status |
|---|---|---|---|---|
| SF-001 | Validate automation activation | Flow is successfully activated | To be documented | Pending validation |
| SF-002 | Validate flow start conditions | Flow starts when configured conditions are met | To be documented | Pending validation |
| SF-003 | Validate verification status update | Verification status is updated correctly | To be documented | Pending validation |
| SF-004 | Validate Department C notification | Notification is triggered when configured conditions are met | To be documented | Pending validation |
| SF-005 | Validate follow-up monitoring | Scheduled flow evaluates eligible records | To be documented | Pending validation |
| SF-006 | Validate flow execution results | Execution details are available for review | To be documented | Pending validation |

#### 6.2 Automation Validation Approach

The following checks are used to evaluate Salesforce automation behaviour:

- Confirm that each flow is saved and activated.
- Review configured entry conditions.
- Verify the triggering record or scheduled execution criteria.
- Examine flow execution details and interview results.
- Confirm that the intended record updates or notifications occur.
- Record errors, unexpected behaviour, and corrective actions.

#### 6.3 Testing Evidence

Supporting evidence may include:

- Salesforce Flow Builder configuration screenshots.
- Flow activation screenshots.
- Debug and execution details.
- Flow interview results.
- Updated Salesforce record screenshots.
- Notification evidence, where applicable.

Note: Automation test statuses must be updated only after the corresponding behaviour has been observed and verified.


### 7. User Acceptance Testing (UAT)

User Acceptance Testing evaluates whether the redesigned onboarding process supports the operational needs of the departments involved.

The UAT scenarios are based on the business requirements identified during the Meridian onboarding analysis.

#### 7.1 UAT Objectives

- Validate the redesigned customer onboarding workflow.
- Ensure departments can access updated application information.
- Verify communication between verification and onboarding teams.
- Confirm follow-up ownership and monitoring.
- Evaluate whether the solution reduces manual coordination and improves trackability.

#### 7.2 UAT Scenario Register

| UAT ID | Business Scenario | Expected Outcome | Actual Outcome | Status |
|---|---|---|---|---|
| UAT-001 | Create a new customer application | Application record is created with valid information | To be tested | Not yet tested |
| UAT-002 | Update an existing application | Updated information is available to authorised users | To be tested | Not yet tested |
| UAT-003 | Complete document verification | Verification outcome is recorded correctly | To be tested | Not yet tested |
| UAT-004 | Notify Department C after verification | Required notification is generated | To be tested | Not yet tested |
| UAT-005 | Assign a follow-up owner | Follow-up responsibility is recorded | To be tested | Not yet tested |
| UAT-006 | Monitor overdue applications | Eligible overdue records are identified | To be tested | Not yet tested |
| UAT-007 | Handle additional verification requirements | Application is directed for further review | To be tested | Not yet tested |
| UAT-008 | Review application status across departments | Current application status is accessible to authorised users | To be tested | Not yet tested |

#### 7.3 UAT Acceptance Criteria

The proposed solution will be considered acceptable when:

- Required application information is recorded accurately.
- Duplicate data entry is reduced through shared records.
- Verification status updates are accessible to the relevant departments.
- Required notifications are generated under the configured conditions.
- Follow-up responsibility and deadlines are identifiable.
- Pending and overdue applications can be monitored.
- Business users can understand the onboarding status without relying entirely on manual email communication.

#### 7.4 UAT Sign-off

Final UAT approval should be recorded after the scenarios have been executed, actual outcomes have been reviewed, and outstanding defects have been addressed.

UAT execution and formal business stakeholder sign-off remain subject to validation.

### 8. Defect Register and Corrective Actions

During project development and data validation, certain issues were identified and corrected.

#### 8.1 Identified Issues

| Defect ID | Issue Identified | Corrective Action | Status |
|---|---|---|---|
| DEF-001 | Blank Drop_Off_Date values caused issues during MySQL import under strict SQL modes | Used NULLIF handling to convert blank values into SQL NULL values | Resolved |
| DEF-002 | Customer type values were inconsistent for specific customer records | Corrected the affected records and revalidated the dataset | Resolved |
| DEF-003 | Salesforce flow execution did not start during a debug attempt because a triggering record was not specified | Reviewed the flow execution configuration and triggering requirements | Configuration reviewed |

#### 8.2 Corrective Action Approach

The following approach was used when addressing identified issues:

1. Identify and reproduce the issue.
2. Determine the likely source of the problem.
3. Apply the appropriate correction.
4. Re-run the relevant validation.
5. Confirm that the corrected records or configurations behave as expected.
6. Retain supporting evidence where available.

#### 8.3 Outstanding Issues

Any remaining Salesforce automation or UAT scenarios must be tested and documented before final project sign-off.

No unresolved defect should be marked as resolved without supporting validation evidence.

### 9. Final Testing Summary

#### 9.1 Completed Validation Activities

The following validation activities have been completed during project development:

| Area | Validation Activity | Result |
|---|---|---|
| Database | Customer record count | Passed |
| Database | Application record count | Passed |
| Database | Document record count | Passed |
| Database | Verification record count | Passed |
| Database | Follow-up record count | Passed |
| Data Analysis | Application status distribution | Passed |
| Data Analysis | Verification outcome distribution | Passed |
| Data Analysis | Document readiness distribution | Passed |
| Data Analysis | Follow-up status distribution | Passed |
| Power BI | KPI and chart validation across four pages | Completed |
| Power BI | Dashboard presentation and layout review | Completed |

#### 9.2 Testing Activities Requiring Further Validation

The following activities require documented execution evidence before final acceptance:

- Complete end-to-end Salesforce automation testing.
- Verification of all configured notification scenarios.
- Execution of all User Acceptance Testing scenarios.
- Review of outstanding defects and corrective actions.
- Formal UAT approval.

#### 9.3 Overall Testing Assessment

The project's database records, analytical outputs, and Power BI dashboard have undergone validation.

Salesforce automation testing and UAT require further evidence-based verification before the entire solution can be considered fully accepted.

#### 9.4 Final Acceptance Status

Project testing status: In Progress

UAT sign-off: Pending

Final project acceptance: Pending

