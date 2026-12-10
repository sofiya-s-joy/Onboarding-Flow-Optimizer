# Power BI Report Documentation

## Project: Meridian Onboarding Flow Optimizer

### 1. Report Overview

The Meridian Onboarding Flow Optimizer is a Business Analyst portfolio project designed to analyse and improve the customer onboarding process of a fictional B2B technology office equipment provider, Meridian Business Solutions.

The Power BI dashboard provides visibility into application progress, document verification, departmental performance, follow-up activities, customer drop-offs, and onboarding efficiency.

The report uses a dataset containing 100 application records and related customer, document, verification, and follow-up information.

### 2. Business Objectives

The primary objectives of this Power BI report are:

- Monitor overall onboarding application performance.
- Identify bottlenecks in document verification.
- Analyse follow-up completion and overdue activities.
- Identify departments associated with application delays and drop-offs.
- Measure onboarding duration against the original business baseline.
- Evaluate progress towards the proposed onboarding improvement target.
- Support data-driven business decisions and process improvements.

### 3. Report Structure

The Power BI report contains four analytical pages:

1. Overall Onboarding Overview
2. Verification and Document Analysis
3. Follow-up and Risk Analysis
4. Business Performance and Improvement

### 4. Report Page Details

#### Page 1: Overall Onboarding Overview

Purpose: To provide a high-level summary of application performance.

Key Performance Indicators:
- Total Applications: 100
- Completed Onboarding: 21
- Pending Applications: 19
- Drop-off Applications: 11
- Average Business Days: 5.81
- Application Drop-off Rate: 11%

Visualisations:
- Application Status Distribution
- Applications by Current Department

Key finding:
Department C has the highest application volume with 40 applications, followed by Department B with 38 and Department A with 22.

#### Page 2: Verification and Document Analysis

Purpose: To evaluate document readiness and verification progress.

Key Performance Indicators:
- Verification Approved: 40
- Verification Rejected: 9
- Documents Ready for Verification: 69

Visualisations:
- Verification Outcome Distribution
- Document Verification Readiness
- Application Status Distribution

Key findings:
- 40 applications have an approved verification outcome.
- 41 are pending verification.
- 10 require additional review.
- 9 have been rejected.
- 69% of documents are ready for verification.

#### Page 3: Follow-up and Risk Analysis

Purpose: To evaluate follow-up performance and identify overdue activities.

Key Performance Indicators:
- Total Follow-ups: 100
- Completed Follow-ups: 46
- Overdue Follow-ups: 42
- Pending Follow-ups: 12
- Follow-up Completion Rate: 46%

Visualisations:
- Follow-up Status Distribution
- Follow-ups by Channel
- Overdue Follow-ups by Channel
- Follow-up Status by Current Department

Key findings:
- 46% of follow-ups have been completed.
- 42% are overdue.
- Email accounts for 73 follow-ups, while phone accounts for 27.
- Of the 42 overdue follow-ups, 39 are email-based and 3 are phone-based.
- Department B has the highest overdue follow-up count, with 24.

#### Page 4: Business Performance and Improvement

Purpose: To measure onboarding efficiency, application drop-offs, and progress against business improvement targets.

Key Performance Indicators:
- Average Onboarding Duration: 7.14 days
- Onboarding Completion Rate: 21%
- Application Drop-off Rate: 11%
- Improvement Against 8-Day Baseline: 0.86 days

Visualisations:
- Application Volume by Onboarding Status
- Drop-offs by Application Priority
- Average Onboarding Duration by Department
- Drop-off Distribution by Department
- Onboarding Duration: Baseline vs Current vs Target

Key findings:
- Average onboarding duration is 7.14 days.
- The process has improved by 0.86 days compared with the original 8-day baseline.
- The proposed target is 4 days.
- A further reduction of 3.14 days is required to achieve the target.
- All 11 recorded application drop-offs belong to Department A.
- Average onboarding duration is displayed for Department C because the completed applications with valid completion dates are assigned to that department.


### 5. DAX Measures and Calculation Logic

The Power BI report uses DAX (Data Analysis Expressions) to calculate key performance indicators and business metrics.

5.1 Average Onboarding Duration

```DAX
Average Onboarding Duration =
AVERAGEX(
    FILTER(
        'applications',
        NOT(ISBLANK('applications'[Onboarding_Completion_Date]))
    ),
    DATEDIFF(
        'applications'[Submission_Date],
        'applications'[Onboarding_Completion_Date],
        DAY
    )
)

5.2 Onboarding Completion Rate
Onboarding Completion Rate =
DIVIDE(
    CALCULATE(
        COUNTROWS('applications'),
        'applications'[Application_Status] = "Onboarding Completed"
    ),
    COUNTROWS('applications'),
    0
)


5.3 Application Drop-off Rate
Application Drop-off Rate =
DIVIDE(
    CALCULATE(
        COUNTROWS('applications'),
        'applications'[Drop_Off_Flag] = "Yes"
    ),
    COUNTROWS('applications'),
    0
)


5.4 Days Improved vs Baseline
Days Improved vs Baseline =
8 - [Average Onboarding Duration]

5.5 Onboarding Benchmark Table
Onboarding Benchmark =
DATATABLE(
    "Stage", STRING,
    {
        {"Baseline"},
        {"Current"},
        {"Target"}
    }
)

5.6 Benchmark Duration
Benchmark Duration =
SWITCH(
    SELECTEDVALUE('Onboarding Benchmark'[Stage]),
    "Baseline", 8,
    "Current", [Average Onboarding Duration],
    "Target", 4
)


5.7 KPI Formatting
- Completion Rate: Percentage, one decimal place.
- Drop-off Rate: Percentage, one decimal place.
- Average Onboarding Duration: Days.
- Days Improved vs Baseline: Days.
- Benchmark Duration: Days.

### 6. Key Business Insights

The Power BI analysis identified the following operational insights:

#### 6.1 Application Distribution
- The dataset contains 100 applications.
- Department C handles 40 applications, Department B handles 38, and Department A handles 22.
- Only 21 applications are marked as Onboarding Completed.
- 11 applications are flagged as drop-offs.

#### 6.2 Verification Bottlenecks
- 41 applications have pending verification outcomes.
- 40 applications have been approved.
- 10 applications require additional review.
- 9 applications have been rejected.
- Only 69% of application documents are ready for verification.

#### 6.3 Follow-up Performance
- 46 out of 100 follow-ups have been completed.
- 42 follow-ups are overdue.
- 12 follow-ups remain pending.
- Department B has the highest overdue follow-up count, with 24.
- Email accounts for 39 of the 42 overdue follow-ups.

#### 6.4 Application Drop-offs
- 11 applications are flagged as drop-offs.
- All 11 recorded drop-offs belong to Department A.
- 10 drop-offs are associated with Normal priority and 1 with Medium priority.

#### 6.5 Onboarding Efficiency
- Average onboarding duration is 7.14 days among applications with valid completion dates.
- This represents an improvement of 0.86 days against the original 8-day baseline.
- The proposed target is 4 days.
- A further reduction of 3.14 days is required to reach the target.
- The available completion-date records show completed applications only under Department C, limiting department-level duration comparisons.

### 7. Business Recommendations

Based on the Power BI analysis and identified onboarding bottlenecks, the following improvements are recommended.

#### 7.1 Improve Application Tracking
- Maintain a shared customer and application record between Department A and Department B.
- Avoid duplicate data entry by allowing authorised departments to access updated application information.
- Introduce clear ownership for application updates.

#### 7.2 Strengthen Verification Coordination
- Maintain a centralised verification status accessible to Departments B and C.
- Configure automatic notifications when verification is completed or requires additional review.
- Introduce periodic status checks to ensure that pending verification cases are not overlooked.

#### 7.3 Improve Follow-up Management
- Assign a named follow-up owner to every pending application.
- Maintain a defined follow-up date and monitor overdue activities.
- Introduce automated reminders for approaching and missed follow-up deadlines.
- Review Department B's overdue follow-up workload, as it accounts for 24 of the 42 overdue follow-ups.

#### 7.4 Reduce Application Drop-offs
- Investigate the 11 drop-offs recorded under Department A.
- Identify common reasons for customer inactivity or incomplete applications.
- Establish a structured escalation process for applications that remain inactive.
- Prioritise follow-ups based on application urgency, pending duration, and current status.

#### 7.5 Improve Onboarding Efficiency
- Use the 8-day baseline and proposed 4-day target to monitor onboarding performance.
- Investigate delays in document submission, verification, and customer response.
- Introduce a separate review workflow for applications requiring complex verification.
- Monitor average onboarding duration regularly to evaluate improvement.

#### 7.6 Strengthen Performance Monitoring
- Review onboarding completion, drop-off, verification, and follow-up KPIs regularly.
- Monitor departmental performance using consistent reporting definitions.
- Use Power BI dashboards to identify recurring bottlenecks and support operational decisions.
- Validate data quality before making management decisions.

### 8. Data Limitations and Assumptions

The Power BI report is based on a structured sample dataset containing 100 application records. The following limitations and assumptions should be considered when interpreting the findings.

#### 8.1 Dataset Limitations
- The project uses fictional business data created for portfolio and process-analysis purposes.
- The dataset contains 100 application records and corresponding customer, document, verification, and follow-up records.
- Findings describe the sample dataset and should not be treated as actual organisational performance.
- A larger dataset would provide stronger evidence of long-term operational trends.

#### 8.2 Onboarding Duration
- Average onboarding duration is calculated using submission and onboarding completion dates.
- Applications without a valid onboarding completion date are excluded from the average duration calculation.
- Department-level duration comparisons are limited because completed applications with valid completion dates are currently recorded only under Department C.
- The DAX calculation uses calendar-day differences. It does not independently exclude weekends or public holidays.

#### 8.3 Follow-up Records
- The current dataset contains 100 follow-up records associated with 100 applications.
- The current one-to-one relationship between applications and follow-ups reflects the structure of this sample dataset.
- In a live business environment, one application may require multiple follow-up activities.
- The data model may therefore need a one-to-many relationship if multiple follow-up records are introduced for an application.

#### 8.4 Verification and Document Readiness
- Verification outcomes and document readiness represent the recorded status in the sample dataset.
- Pending verification records may change as additional documents are submitted and reviewed.
- The dashboard represents a point-in-time view and does not independently capture historical status changes.

#### 8.5 Business Target Assumptions
- The original onboarding baseline is assumed to be 8 days.
- The proposed onboarding improvement target is 4 days.
- These values are business assumptions used for performance comparison.
- The 4-day target has not been demonstrated as achieved by the current dataset.

#### 8.6 Interpretation of Results
- Drop-off and overdue follow-up patterns identify areas requiring further investigation.
- The dashboard identifies associations and operational patterns but does not independently establish the root causes of delays or customer drop-offs.
- Recommendations should be validated through process discussions, stakeholder feedback, and further operational evidence.


### 9. Project Conclusion

The Meridian Onboarding Flow Optimizer Power BI report provides a consolidated view of customer onboarding operations across four analytical pages.

The analysis identifies several areas requiring operational attention:

- Low onboarding completion, with 21% of applications marked as completed.
- Verification bottlenecks, with 41% of verification records still pending.
- Follow-up inefficiency, with 42% of follow-ups overdue.
- Application drop-offs concentrated in Department A.
- Average onboarding duration of 7.14 days against the proposed 4-day target.

The analysis also highlights opportunities to improve departmental coordination, centralise application tracking, strengthen verification notifications, and establish accountable follow-up processes.

The Power BI dashboard transforms structured operational data into actionable business insights and supports evidence-based process improvement.

This deliverable demonstrates the application of Business Analysis concepts, data modelling, DAX calculations, KPI development, and business intelligence reporting.

The findings and recommendations can be used as a foundation for further process redesign and CRM automation within the Meridian Onboarding Flow Optimizer project.

