# Meridian Onboarding Flow Optimizer
## Python Data Analysis Summary

### 1. Project Overview

This project analyzes a fictional B2B technology company's customer onboarding process. The objective is to identify application drop-offs, document readiness issues, verification delays, and follow-up management gaps.

### 2. Dataset Overview

Five datasets were analyzed:

| Dataset | Records |
|---|---:|
| Applications | 100 |
| Customers | 100 |
| Documents | 100 |
| Verification | 100 |
| Follow-ups | 100 |
| Total | 500 |

### 3. Tools and Technologies

- Python 3.14
- Pandas
- Matplotlib
- JupyterLab

### 4. Analysis Performed

- Dataset inspection and missing-value analysis.
- Date conversion and processing-time calculations.
- Application completion and departmental performance.
- Document readiness and verification outcomes.
- Follow-up status, response rates, and escalation analysis.
- Prospect-specific drop-off and follow-up analysis.
- Data validation and visualizations.

### 5. Key Business Findings

| Finding | Result |
|---|---:|
| Total applications | 100 |
| Completed applications | 21 |
| Prospect drop-offs | 11 |
| Prospect drop-off rate | 13.92% |
| Verification-ready documents | 69% |
| Overdue follow-ups | 42 |
| Overdue follow-ups not escalated | 17 |
| Overdue escalation rate | 59.52% |
| Customer response rate | 36% |

### 6. Important Insights

- Nine of the eleven Prospect drop-offs were associated with no response to document requests.
- Normal-priority Prospects recorded the highest drop-off rate at 32.26%.
- Thirty-one document records were not verification-ready.
- Forty-two follow-ups were overdue, of which seventeen were not escalated.
- Phone follow-ups showed a higher observed customer response rate than email follow-ups. This is an association, not proof of causation.
- Department C had the highest average recorded processing duration among the three departments, although its sample was smaller.

### 7. Business Recommendations

1. Introduce automated document reminders and response tracking.
2. Maintain a shared customer record to reduce duplicate data entry.
3. Establish centralized verification-status visibility.
4. Assign clear follow-up owners and due dates.
5. Implement priority-based escalation rules.
6. Monitor follow-up performance through operational dashboards.

### 8. Limitations

- The dataset is synthetic and represents a fictional business scenario.
- Some date fields are missing because the associated process stages were not completed or recorded.
- Processing-time comparisons use only records with both start and end dates.
- Observed relationships do not establish causation.
- Findings should be validated against real operational data before implementation.

### 9. Conclusion

The Python analysis identified document-readiness issues, Prospect drop-offs, verification bottlenecks, and overdue follow-up management gaps.

The findings provide a data-supported basis for the proposed onboarding redesign and demonstrate the use of Python for business analysis and operational decision support.


### 10. Detailed Analytical Findings

#### Application Completion
- 21 applications were completed.
- Average completion time was 7.14 days.
- Median completion time was 7 days.
- All 21 completed applications finished before their target completion dates.
- Average completion was 6.14 days ahead of target.

#### Departmental Processing
| Department | Records with Recorded Dates | Average Processing Time |
|---|---:|---:|
| Department A | 80 | 1.00 days |
| Department B | 58 | 1.88 days |
| Department C | 21 | 2.14 days |

Department C had the highest average recorded processing duration. However, the sample sizes differ, so the comparison should be interpreted cautiously.

#### Document Readiness and Verification
- 69 records were verification-ready.
- 31 records were not verification-ready.
- Among the 69 records with complete documents:
  - 40 were Approved.
  - 10 were Pending.
  - 10 required Additional Review.
  - 9 were Rejected.
- Complete documentation did not guarantee verification approval.

#### Follow-up Performance
- Email response rate: 26.03% (19 responses out of 73).
- Phone response rate: 62.96% (17 responses out of 27).
- 46 follow-ups were completed.
- Average completion duration was 2.15 days.
- 36 completed follow-ups were early or on time.
- 10 completed follow-ups were late.
- Average lateness among the 10 late follow-ups was 3.1 days.

These channel differences are descriptive associations and do not establish that one communication channel causes better responses.

#### Prospect-specific Findings
- All 11 application drop-offs occurred among Prospects.
- Normal-priority Prospects had a 32.26% drop-off rate.
- High-priority Prospects had no observed drop-offs.
- All 10 late completed Prospect follow-ups belonged to Normal-priority applications.
- All 17 un-escalated overdue Prospect follow-ups had complete documents.
- All 42 overdue Prospect follow-ups recorded no customer response.

These findings suggest opportunities to improve follow-up ownership, escalation consistency, and document-request communication.