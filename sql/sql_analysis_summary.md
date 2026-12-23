# Healthcare Operations & Patient Appointment Analytics
## SQL Analysis — Results and Business Insights

This document presents the results of the SQL analysis performed on the Medical Appointment No Shows dataset. It covers 10 business questions, along with key observations and business interpretations.

---

## BQ-01: What is the overall appointment attendance and no-show rate?

### Query Output

| Total Appointments | Attended Appointments | Missed Appointments | Attendance Rate (%) | No-show Rate (%) |
|---:|---:|---:|---:|---:|
| 110527 | 88208 | 22319 | 79.81 | 20.19 |

### Key Observation
[Describe the overall attendance and no-show percentages.]

### Business Interpretation
[Explain what the attendance and no-show rates indicate about appointment operations.]

---

## BQ-02: How do appointment volumes and no-show rates vary by month?

### Query Output

| Appointment Month | Total Appointments | Missed Appointments | No-show Rate (%) |
|---|---:|---:|---:|
| 2016-04-01 | 3235 | 633 | 19.57 |
| 2016-05-01 | 80841 | 16804 | 20.79 |
| 2016-06-01 | 26451 | 4882 | 18.46 |

### Key Observation
[Identify the month with the highest appointment volume and compare monthly no-show rates.]

### Business Interpretation
[Explain how monthly appointment patterns can help management understand demand and plan operational resources.]

---

## BQ-03: Which age groups have higher appointment no-show rates?

### Query Output

| Age Group | Total Appointments | Missed Appointments | No-show Rate (%) |
|---|---:|---:|---:|
| Children | 27379 | 5997 | 21.90 |
| Young Adults | 16731 | 4124 | 24.65 |
| Adults | 22022 | 4806 | 21.82 |
| Middle-aged | 23221 | 4150 | 17.87 |
| Seniors | 21173 | 3242 | 15.31 |
| Unknown | 1 | 0 | 0.00 |

### Key Observation
[Identify the age group with the highest no-show rate and compare attendance patterns across age groups.]

### Business Interpretation
[Explain how age-group patterns could help the hospital understand which patient segments may need additional appointment support.]

---

## BQ-04: How does appointment attendance differ between repeat and one-time patients?

### Query Output

| Patient Type | Total Appointments | Attended Appointments | Missed Appointments | No-show Rate (%) |
|---|---:|---:|---:|---:|
| One-time Patient | 37920 | 30802 | 7118 | 18.77 |
| Repeat Patient | 72607 | 57406 | 15201 | 20.94 |

### Key Observation
[Compare the no-show rates of repeat and one-time patients.]

### Business Interpretation
[Explain how understanding repeat-patient attendance patterns could support patient engagement and scheduling strategies.]

---

## BQ-05: How does appointment booking lead time relate to no-show rates?

### Query Output

| Lead Time Group | Total Appointments | Missed Appointments | No-show Rate (%) |
|---|---:|---:|---:|
| Same Day | 38563 | 1792 | 4.65 |
| 1–7 Days | 32185 | 7772 | 24.15 |
| 8–30 Days | 29396 | 9325 | 31.72 |
| 31–60 Days | 8283 | 2829 | 34.15 |
| More than 60 Days | 2095 | 596 | 28.45 |

### Key Observation
[Identify how no-show rates vary across different booking lead-time groups.]

### Business Interpretation
[Explain how booking lead time patterns could help improve scheduling and appointment management.]

---

## BQ-06: Which weekdays have the highest appointment volumes and no-show rates?

### Query Output

| Weekday | Total Appointments | Missed Appointments | No-show Rate (%) |
|---|---:|---:|---:|
| Monday | 22715 | 4690 | 20.65 |
| Tuesday | 25640 | 5152 | 20.09 |
| Wednesday | 25867 | 5093 | 19.69 |
| Thursday | 17247 | 3338 | 19.35 |
| Friday | 19019 | 4037 | 21.23 |
| Saturday | 39 | 9 | 23.08 |

### Key Observation
[Identify the busiest weekday and the weekday with the highest no-show rate.]

### Business Interpretation
[Explain how weekday appointment patterns could support staff allocation and scheduling decisions.]

---

## BQ-07: How do no-show rates differ between appointments with and without SMS reminders?

### Query Output

| SMS Status | Total Appointments | Attended Appointments | Missed Appointments | No-show Rate (%) |
|---|---:|---:|---:|---:|
| SMS Received | 75045 | 62510 | 12535 | 16.70 |
| No SMS Received | 35482 | 25698 | 9784 | 27.57 |

### Key Observation
[Compare the no-show rates between appointments where SMS reminders were received and those where they were not.]

### Business Interpretation
[Explain what the comparison suggests about reminder coverage. This is an association, not proof that SMS reminders cause changes in attendance.]

---

## BQ-08: Which age groups have higher no-show rates among patients who received SMS reminders?

### Query Output

| Age Group | Total SMS Appointments | Missed Appointments | No-show Rate (%) |
|---|---:|---:|---:|
| Young Adults | 5715 | 2031 | 35.54 |
| Adults | 7399 | 2271 | 30.69 |
| Children | 8021 | 2425 | 30.23 |
| Middle-aged | 7714 | 1782 | 23.10 |
| Seniors | 6633 | 1275 | 19.22 |

### Key Observation
[Identify age groups with relatively high no-show rates despite SMS reminders.]

### Business Interpretation
[Explain why SMS reminders alone may not address all appointment attendance challenges and why additional patient engagement approaches could be explored.]

---

## BQ-09: Which neighbourhoods have the highest appointment no-show rates?

*Only neighbourhoods with at least 100 appointments are included to reduce the impact of very small sample sizes.*

### Query Output

| Neighbourhood | Total Appointments | Missed Appointments | No-show Rate (%) |
|---|---:|---:|---:|
| [Neighbourhood] | [Value] | [Value] | [Value] |

### Key Observation
[Identify neighbourhoods with relatively high no-show rates and compare their appointment volumes.]

### Business Interpretation
[Explain how location-level patterns could help management investigate accessibility, communication, and scheduling challenges.]

---

## BQ-10: Which combinations of age group, lead time, and SMS status are associated with higher no-show rates?

*Only combinations with at least 30 appointments are included.*

### Query Output

| Age Group | Lead Time Group | SMS Status | Total Appointments | Missed Appointments | No-show Rate (%) |
|---|---|---|---:|---:|---:|
| [Age Group] | [Lead Time] | [SMS Status] | [Value] | [Value] | [Value] |

### Key Observation
[Identify combinations with relatively high no-show rates and sufficient appointment volume.]

### Business Interpretation
[Explain how combining patient age groups, booking lead times, and SMS status can help identify segments that may benefit from further investigation or targeted engagement.]

---

## Overall SQL Analysis Summary

### Key Findings
- [Finding 1]
- [Finding 2]
- [Finding 3]
- [Finding 4]
- [Finding 5]

### Business Recommendations
- [Recommendation 1]
- [Recommendation 2]
- [Recommendation 3]

### Limitations
- The analysis is based on historical appointment data from 2016.
- The results show associations and patterns, not causal relationships.
- Very small neighbourhood groups are excluded from the neighbourhood comparison.
- The dataset does not contain actual appointment revenue or financial loss information.

---

*Note: All observations and recommendations should be based on the actual SQL query results. No assumptions should be presented as findings.*
