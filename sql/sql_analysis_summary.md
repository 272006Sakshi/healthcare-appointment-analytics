# Healthcare Operations & Patient Appointment Analytics
## SQL Analysis — Results and Business Insights

This report documents the outputs of 10 SQL business questions, the key patterns observed, and their operational implications. The analysis uses 110,527 historical appointment records from the 2016 Brazilian Medical Appointment No Shows dataset.

> **Interpretation note:** No-show rates describe associations in this historical dataset. They do not establish that a particular factor caused a patient to miss an appointment.

---

## BQ-01: What is the overall appointment attendance and no-show rate?

**Business objective:** Establish a baseline measure of appointment performance by quantifying attended and missed appointments.

### Query Output

| Total Appointments | Attended Appointments | Missed Appointments | Attendance Rate (%) | No-show Rate (%) |
|---:|---:|---:|---:|---:|
| 110527 | 88208 | 22319 | 79.81 | 20.19 |

### Key Observation
Of the 110,527 appointments, 88,208 were attended and 22,319 were missed. The overall attendance rate was 79.81%, while the no-show rate was 20.19%—approximately one in five scheduled appointments.

### Business Interpretation
The overall no-show rate provides a baseline for monitoring appointment performance. A missed-appointment rate of around one in five may create gaps in clinic schedules and complicate resource planning. Operations teams can use this KPI to track future improvements while investigating the patient and scheduling patterns explored in the remaining questions.

---

## BQ-02: How do appointment volumes and no-show rates vary by month?

**Business objective:** Understand how appointment demand and missed-appointment rates varied across the months represented in the dataset.

### Query Output

| Appointment Month | Total Appointments | Missed Appointments | No-show Rate (%) |
|---|---:|---:|---:|
| 2016-04-01 | 3235 | 633 | 19.57 |
| 2016-05-01 | 80841 | 16804 | 20.79 |
| 2016-06-01 | 26451 | 4882 | 18.46 |

### Key Observation
May 2016 had the highest appointment volume (80,841) and the highest no-show rate (20.79%). June had the lowest no-show rate (18.46%), while April's rate was 19.57%.

### Business Interpretation
The monthly results show that appointment demand and no-show rates varied during the observed period. These patterns can help operations teams understand workload and monitor attendance. However, April and June cover partial months in this dataset, so their total appointment volumes should not be compared as if all three months were complete.

---

## BQ-03: Which age groups have higher appointment no-show rates?

**Business objective:** Identify age segments with comparatively high missed-appointment rates so that patient engagement needs can be investigated.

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
Young Adults (18–29) had the highest no-show rate at 24.65%, followed by Children at 21.90% and Adults at 21.82%. Seniors had the lowest rate at 15.31%. The Unknown category contains only one appointment and is not meaningful for segment comparison.

### Business Interpretation
The age-group comparison indicates that missed-appointment rates were higher among younger appointment groups in this dataset, particularly young adults. The hospital could investigate whether communication preferences, appointment timing, or other barriers differ across age segments before designing targeted engagement approaches. Age alone should not be treated as an explanation for non-attendance.

---

## BQ-04: How does appointment attendance differ between repeat and one-time patients?

**Business objective:** Compare appointment-level attendance patterns for patients with one appointment and patients with multiple appointments in the dataset.

### Query Output

| Patient Type | Total Appointments | Attended Appointments | Missed Appointments | No-show Rate (%) |
|---|---:|---:|---:|---:|
| One-time Patient | 37920 | 30802 | 7118 | 18.77 |
| Repeat Patient | 72607 | 57406 | 15201 | 20.94 |

### Key Observation
Appointments belonging to repeat patients had a no-show rate of 20.94%, compared with 18.77% for one-time patients—a difference of 2.17 percentage points. Repeat-patient appointments account for 72,607 appointment records, compared with 37,920 for one-time patients.

### Business Interpretation
Repeat-patient appointments had a somewhat higher missed-appointment rate in this dataset. Because repeat patients account for a larger share of appointment records, understanding their scheduling and attendance patterns may be useful for operational planning. These figures count appointments, not distinct patients within each segment, and do not show that repeat attendance causes missed appointments.

---

## BQ-05: How does appointment booking lead time relate to no-show rates?

**Business objective:** Examine how the number of days between booking and the scheduled appointment is associated with missed-appointment rates.

### Query Output

| Lead Time Group | Total Appointments | Missed Appointments | No-show Rate (%) |
|---|---:|---:|---:|
| Same Day | 38563 | 1792 | 4.65 |
| 1–7 Days | 32185 | 7772 | 24.15 |
| 8–30 Days | 29396 | 9325 | 31.72 |
| 31–60 Days | 8283 | 2829 | 34.15 |
| More than 60 Days | 2095 | 596 | 28.45 |

### Key Observation
Same-day appointments had the lowest no-show rate at 4.65%. The rate increased across the 1–7 day (24.15%), 8–30 day (31.72%), and 31–60 day (34.15%) groups. It then decreased to 28.45% for appointments booked more than 60 days in advance. Five records with invalid negative lead times were excluded from this analysis.

### Business Interpretation
The results show an association between booking lead time and no-show rates in this dataset, with the highest rate among appointments booked 31–60 days in advance. Scheduling teams could investigate whether longer waits create more opportunities for plans to change and whether confirmation or reminder processes should be reviewed for appointments booked further ahead. The analysis does not establish that lead time itself causes missed appointments.

---

## BQ-06: Which weekdays have the highest appointment volumes and no-show rates?

**Business objective:** Identify weekday differences in appointment demand and missed-appointment rates to support scheduling and staffing review.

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
Wednesday had the highest appointment volume (25,867), closely followed by Tuesday (25,640). Among Monday to Friday, Friday had the highest no-show rate (21.23%) and Thursday had the lowest (19.35%). Saturday's rate was 23.08%, but it was based on only 39 appointments.

### Business Interpretation
The weekday distribution can help managers understand when appointment demand is concentrated. Wednesday and Tuesday account for the largest appointment volumes in the observed data, while Friday's no-show rate is the highest among weekdays. Saturday's small appointment count makes its rate unstable, so it should not be treated as a reliable basis for operational decisions without more data.

---

## BQ-07: How do no-show rates differ between appointments with and without SMS reminders?

**Business objective:** Compare appointment attendance by SMS reminder status and assess how reminder coverage is associated with no-show patterns.

### Query Output

| SMS Status | Total Appointments | Attended Appointments | Missed Appointments | No-show Rate (%) |
|---|---:|---:|---:|---:|
| No SMS Received (sms_received = 0) | 75045 | 62510 | 12535 | 16.70 |
| SMS Received (sms_received = 1) | 35482 | 25698 | 9784 | 27.57 |

### Key Observation
Appointments marked as having received an SMS had a no-show rate of 27.57%, compared with 16.70% for appointments without an SMS. The difference is 10.87 percentage points. The dataset contains 35,482 appointments with SMS received and 75,045 without SMS received.

### Business Interpretation
In this dataset, appointments marked as having received an SMS had a higher observed no-show rate than appointments without an SMS. This should not be interpreted as evidence that SMS reminders increase no-shows or are ineffective. Reminder allocation may differ across patient groups or appointment circumstances, and the dataset does not establish why an SMS was sent. The finding supports further investigation of reminder targeting, timing, delivery, and patient response.

---

## BQ-08: Which age groups have higher no-show rates among patients who received SMS reminders?

**Business objective:** Within appointments marked as having received an SMS, identify age groups with comparatively high no-show rates.

### Query Output

| Age Group | Total SMS Appointments | Missed Appointments | No-show Rate (%) |
|---|---:|---:|---:|
| Young Adults | 5715 | 2031 | 35.54 |
| Adults | 7399 | 2271 | 30.69 |
| Children | 8021 | 2425 | 30.23 |
| Middle-aged | 7714 | 1782 | 23.10 |
| Seniors | 6633 | 1275 | 19.22 |

### Key Observation
Among appointments with SMS received, Young Adults had the highest no-show rate (35.54%), followed by Adults (30.69%) and Children (30.23%). Seniors had the lowest rate at 19.22%.

### Business Interpretation
The age-group comparison suggests that SMS receipt alone does not correspond to the same attendance pattern across all age groups. The hospital could investigate whether additional engagement methods or different reminder approaches are appropriate for groups with higher observed no-show rates. This is a descriptive comparison and does not measure the causal effectiveness of SMS reminders.

---

## BQ-09: Which neighbourhoods have the highest appointment no-show rates?

**Business objective:** Compare appointment volumes and no-show rates across neighbourhoods, focusing on locations with a meaningful number of appointment records.

*The SQL query includes only neighbourhoods with at least 100 appointments to reduce the influence of very small sample sizes.*

### Query Output
The complete 74-row result is available in [BQ09_neighbourhood_results.csv](../reports/BQ09_neighbourhood_results.csv). The table below highlights the five highest and five lowest no-show rates; the CSV contains all neighbourhoods.

### Key Observation
Among the 74 neighbourhoods meeting the 100-appointment threshold, SANTOS DUMONT had the highest no-show rate (28.92%; 369 missed out of 1,276 appointments). It was followed by SANTA CECÍLIA (27.46%; 123/448) and SANTA CLARA (26.48%; 134/506). MÁRIO CYPRESTE had the lowest rate (14.56%; 54/371), followed by SOLON BORGES (14.71%; 69/469). The filtered neighbourhood results cover 110,306 appointments and 22,283 missed appointments; 221 records fall outside this comparison because their neighbourhoods did not meet the 100-appointment threshold.

### Business Interpretation
Neighbourhood-level differences can help identify locations for further operational investigation. Higher observed rates may prompt a review of access, transport, communication, or scheduling factors, but the dataset does not contain enough information to establish the reason for these differences. Consider both appointment volume and no-show rate when interpreting neighbourhood results.

---

## BQ-10: Which combinations of age group, lead time, and SMS status are associated with higher no-show rates?

**Business objective:** Explore how age group, booking lead-time category, and SMS status combine to identify appointment segments with comparatively high no-show rates.

*The SQL query includes only combinations with at least 30 appointments to avoid highlighting very small groups.*

### Query Output
The complete result contains 45 combinations. Save the full query output separately as reports/results/BQ10_segment_results.csv. A concise summary of the highest-rate combinations can be added to this report after the CSV is exported and reviewed.

### Key Observation
The highest no-show rate was 55.42% for Children with appointments booked more than 60 days in advance and no SMS received (46 missed out of 83 appointments). Other high-rate combinations included Adults booked more than 60 days ahead without SMS (45.95%; 51/111) and Children booked 31–60 days ahead without SMS (45.33%; 403/889). At the other end, Seniors with same-day appointments and no SMS had the lowest rate (3.05%; 193/6,321). These results indicate that longer lead-time groups, particularly those without SMS, feature prominently among the higher-rate segments; however, rates should be considered alongside group size.

### Business Interpretation
Combining age group, lead time, and SMS status can reveal segments whose attendance patterns may warrant closer review. These segments can help the hospital prioritise further investigation and evaluate whether scheduling or patient-engagement processes need attention. The results are observational and should not be interpreted as proof that any one characteristic causes a missed appointment.

---

## Overall SQL Analysis Summary

### Key Findings
- Overall no-show rate was 20.19% across 110,527 appointments.
- Young Adults had the highest no-show rate among the age groups (24.65%).
- Repeat-patient appointments had a higher no-show rate than one-time-patient appointments (20.94% vs. 18.77%).
- The 31–60 day lead-time group had the highest no-show rate (34.15%); same-day appointments had the lowest (4.65%).
- Friday had the highest no-show rate among weekdays (21.23%), while Wednesday had the highest appointment volume (25,867).
- Appointments marked as SMS received had a higher observed no-show rate than those without SMS (27.57% vs. 16.70%); this is an association, not a causal effect.
- Among neighbourhoods with at least 100 appointments, SANTOS DUMONT had the highest no-show rate (28.92%), while MÁRIO CYPRESTE had the lowest (14.56%).\n- In the 45 qualifying age/lead-time/SMS combinations, the highest no-show rate was 55.42% for Children booked more than 60 days ahead with no SMS received (83 appointments).

### Business Recommendations for Further Investigation
- Monitor the overall no-show rate as a baseline operational KPI.
- Review appointment confirmation and reminder processes for appointments booked further in advance.
- Investigate attendance patterns among younger age groups and repeat-patient appointments.
- Review SMS targeting and delivery context before drawing conclusions about reminder effectiveness.
- Use neighbourhood and combined-segment results to prioritise further investigation, while considering group sizes.

### Limitations
- The analysis is based on historical appointment data from 2016.
- The results show associations and patterns, not causal relationships.
- April and June are partial months in the dataset.
- Saturday has a very small appointment volume (39 records), so its no-show rate should be interpreted cautiously.
- The neighbourhood analysis excludes groups with fewer than 100 appointments.
- The combined-segment analysis excludes groups with fewer than 30 appointments.
- The dataset does not contain actual appointment revenue or financial loss information.
