# Healthcare Operations & Patient Appointment Analytics

An end-to-end Data Analytics project focused on understanding patient appointment attendance, identifying no-show patterns, and evaluating healthcare scheduling efficiency using Python, SQL, and Power BI.

## Project Overview

Missed healthcare appointments can affect operational efficiency, resource planning, and patient access to healthcare services.

This project analyzes historical medical appointment data to identify attendance patterns, understand factors associated with missed appointments, and generate actionable insights that can support better scheduling and patient engagement.

The analysis uses a public Brazilian medical appointment dataset from 2016. A fictional healthcare organization, **MediCare Hospital Network**, provides the business scenario for this project.

## Business Problem

Healthcare operations teams need better visibility into:

- Overall appointment attendance and no-show rates.
- Patient groups with higher missed appointment rates.
- The relationship between appointment lead time and attendance.
- SMS reminder coverage and attendance patterns.
- Neighbourhood-level appointment demand and no-show patterns.

The objective is to use historical appointment data to support evidence-based operational decisions.

## Project Objectives

1. Measure overall appointment attendance and no-show rates.
2. Analyze attendance patterns across different age groups.
3. Understand repeat-patient appointment behaviour.
4. Evaluate the relationship between booking lead time and no-shows.
5. Compare attendance patterns by weekday and month.
6. Examine attendance patterns by SMS reminder status.
7. Identify neighbourhoods with higher appointment volumes and no-show rates.
8. Develop actionable recommendations for improving appointment operations.

## Dataset

**Dataset:** Medical Appointment No Shows

**Source:** [Kaggle – Medical Appointment No Shows](https://www.kaggle.com/datasets/joniarroba/noshowappointments)

**Original records:** 110,527 appointments

**Original columns:** 14

The dataset includes information about:

- Patient identifiers
- Appointment scheduling dates
- Patient demographics
- Health-related indicators
- SMS reminder status
- Neighbourhood
- Appointment attendance status

**Note:** The dataset contains historical Brazilian healthcare appointment records. MediCare Hospital Network is a fictional business scenario and is not the actual source of the data.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning and exploratory analysis |
| Pandas & NumPy | Data manipulation |
| Matplotlib & Seaborn | Data visualization |
| PostgreSQL | SQL-based business analysis |
| Power BI | Interactive dashboard |
| Excel | Data inspection and supporting analysis |
| GitHub | Project documentation and version control |

## Key Performance Indicators (KPIs)

- Total Appointments
- Attended Appointments
- Missed Appointments
- Appointment Attendance Rate
- Appointment No-show Rate
- Unique Patients
- Average Appointment Lead Time
- SMS Reminder Coverage
- Repeat Patient Rate

## Business Questions

1. What is the overall appointment attendance and no-show rate?
2. How do appointment volumes and no-show rates vary by month and weekday?
3. Which age groups have higher no-show rates?
4. How does attendance differ between repeat and one-time patients?
5. How is appointment lead time associated with no-show rates?
6. Which weekdays experience the highest appointment demand and missed appointments?
7. How do attendance patterns differ by SMS reminder status?
8. Which patient segments have higher no-show rates despite receiving SMS reminders?
9. Which neighbourhoods have higher appointment volumes and no-show rates?
10. Which combinations of age group, lead time, and SMS status are associated with higher no-show rates?

## Project Workflow

- [x] Phase 1: Business Understanding
- [x] Phase 2: Data Understanding
- [ ] Phase 3: Data Cleaning
- [ ] Phase 4: SQL Analysis
- [ ] Phase 5: Exploratory Data Analysis
- [ ] Phase 6: Power BI Dashboard
- [ ] Phase 7: Insights & Recommendations
- [ ] Phase 8: Final Documentation

## Repository Structure

```text
healthcare-appointment-analytics/
│
├── data/
│   ├── dataset information
│   
├── notebooks/
│   ├── 01_data_understanding.ipynb
│   └── 02_data_cleaning.ipynb
│
├── sql/
├── powerbi/
├── reports/
├── images/
└── README.md
```

## Important Analytical Considerations

- No-show status is interpreted as `Yes` for missed appointments and `No` for attended appointments.
- Negative ages and negative lead times are treated as data quality issues and investigated before analysis.
- Observed associations are not interpreted as proof of causation.
- SMS reminder comparisons are observational and do not establish the causal effect of reminders.
- The dataset is historical and covers a limited appointment period, so long-term seasonal conclusions are outside the project's scope.
- The dataset does not provide sufficient information to calculate actual hospital revenue loss.

