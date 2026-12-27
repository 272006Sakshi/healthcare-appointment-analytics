# Healthcare Operations & Patient Appointment Analytics

An end-to-end data analytics project that examines outpatient appointment attendance, missed appointments (no-shows), and scheduling patterns using Python, PostgreSQL, and Power BI.

## Project Overview

Missed appointments can affect clinic capacity, scheduling efficiency, and patient access to care. This project analyses historical appointment records to quantify attendance, identify patterns associated with no-shows, and translate findings into operational questions for healthcare management.

The dataset contains historical Brazilian medical appointment records from 2016. **MediCare Hospital Network is a fictional business scenario used to frame the analysis; it is not the source of the dataset.**

## Business Problem

Healthcare operations teams need visibility into appointment performance and patterns associated with missed visits, including patient age groups, booking lead time, SMS reminder status, weekdays, and neighbourhoods. The project uses descriptive analysis to identify where further operational investigation may be useful.

## Project Objectives

1. Measure overall appointment attendance and no-show rates.
2. Compare attendance patterns across age groups.
3. Compare appointment-level attendance for one-time and repeat patients.
4. Examine the association between booking lead time and no-shows.
5. Analyse weekday and monthly appointment patterns.
6. Compare attendance by SMS reminder status.
7. Identify neighbourhoods with higher appointment volumes and no-show rates.
8. Explore combinations of age group, lead time, and SMS status associated with higher no-show rates.
9. Communicate findings and practical areas for further investigation.

## Dataset

- **Dataset:** Medical Appointment No Shows
- **Source:** [Kaggle – Medical Appointment No Shows](https://www.kaggle.com/datasets/joniarroba/noshowappointments)
- **Original size:** 110,527 appointment records and 14 columns
- **Analysis table:** 110,527 records and 16 columns after adding lead-time and data-quality flag fields.

The original and cleaned patient-level CSV files are intentionally not committed to this public repository. Follow [Dataset Information](data/Dataset%20Information.md) to download and place the source file locally.

## Tools

| Tool | Use |
|---|---|
| Python | Data understanding, cleaning, and exploratory analysis |
| Pandas and NumPy | Data preparation and analysis |
| Matplotlib and Seaborn | Visualisation |
| PostgreSQL | Business-question analysis |
| Power BI | Interactive dashboard (next phase) |
| GitHub | Version control and project documentation |

## Key Performance Indicators

- Total appointments
- Attended appointments and attendance rate
- Missed appointments and no-show rate
- Unique patients
- Average appointment lead time
- SMS reminder coverage
- Repeat-patient appointment share

## Business Questions

1. What are the overall appointment attendance and no-show rates?
2. How do appointment volumes and no-show rates vary by month and weekday?
3. Which age groups have higher no-show rates?
4. How does attendance differ between repeat and one-time patients?
5. How is appointment lead time associated with no-show rates?
6. Which weekdays have the highest appointment demand and missed appointments?
7. How do attendance patterns differ by SMS reminder status?
8. Which age groups have higher no-show rates among SMS recipients?
9. Which neighbourhoods have higher appointment volumes and no-show rates?
10. Which combinations of age group, lead time, and SMS status are associated with higher no-show rates?

## Current Findings

- **Overall:** 110,527 appointments; 79.81% attended and 20.19% missed.
- **Age:** Young Adults had the highest age-group no-show rate (24.65%).
- **Lead time:** The 31–60 day group had the highest no-show rate (34.15%); same-day appointments had the lowest (4.65%).
- **SMS:** Appointments marked as SMS received had a higher observed no-show rate (27.57%) than appointments without SMS (16.70%). This is an observational difference, not evidence that SMS causes no-shows.
- **Neighbourhood:** Among areas with at least 100 appointments, SANTOS DUMONT had the highest rate (28.92%) and MÁRIO CYPRESTE the lowest (14.56%).
- **Combined segments:** The highest observed rate was 55.42% for Children with lead time over 60 days and no SMS received (46 missed out of 83 appointments).

See the [SQL results and business interpretation](sql/sql_analysis_summary.md) for all 10 business questions and the detailed result files.

## Project Workflow

- [x] Phase 1 – Business Understanding
- [x] Phase 2 – Data Understanding
- [x] Phase 3 – Data Cleaning
- [x] Phase 4 – SQL Analysis
- [x] Phase 5 – Python Exploratory Data Analysis
- [ ] Phase 6 – Power BI Dashboard
- [ ] Phase 7 – Final Recommendations
- [ ] Phase 8 – Final Documentation and Presentation

## Repository Structure

```text
healthcare-appointment-analytics/
├── data/
│   ├── raw/                         # Local source CSV (not committed)
│   ├── cleaned/                     # Local cleaned CSV (not committed)
│   └── Dataset Information.md
├── notebooks/
│   ├── 01_data_understanding.ipynb
│   ├── 02_data_cleaning.ipynb
│   └── 03_exploratory_data_analysis.ipynb
├── sql/
│   ├── Business questions.md
│   ├── database table.sql
│   ├── queries.sql
│   └── sql_analysis_summary.md
├── reports/
│   ├── BQ09_neighbourhood_results.csv
│   ├── BQ10_segment_results.csv
│   └── README.md
├── powerbi/
│   └── README.md
├── images/
│   └── README.md
├── .gitignore
├── LICENSE
├── requirements.txt
└── README.md
```

## How to Run the Project

1. Clone this repository.
2. Download the Kaggle CSV and save it as `data/raw/KaggleV2-May-2016.csv`.
3. Install the Python dependencies: `pip install -r requirements.txt`.
4. Open Jupyter Notebook from the repository root.
5. Run the notebooks in order:
   - `01_data_understanding.ipynb`
   - `02_data_cleaning.ipynb` (exports `data/cleaned/healthcare_appointments_cleaned.csv`)
   - `03_exploratory_data_analysis.ipynb`
6. Create a PostgreSQL database and run `sql/database table.sql`; import the cleaned CSV into the `appointments` table.
7. Run the 10 business queries in `sql/queries.sql`. Results and interpretations are documented in `sql/sql_analysis_summary.md`.

## Important Analytical Considerations

- `No-show = Yes` means the appointment was missed; `No-show = No` means it was attended.
- One invalid age value (-1) was converted to missing; the appointment record was retained.
- Five negative lead-time records were flagged and excluded only from lead-time-based analyses; they were not deleted from the dataset.
- The `Handcap` field contains values from 0 to 4 and was preserved rather than forced into a binary field.
- SMS, age, lead-time, weekday, and neighbourhood comparisons are descriptive associations, not causal findings.
- April and June are partial months in the dataset; monthly volume comparisons require caution.
- The dataset does not contain actual hospital revenue information, so financial loss is not calculated.
- The data is historical (2016) and should not be treated as a representation of current hospital operations.

## Project Reports

- [SQL analysis summary](sql/sql_analysis_summary.md)
- [Neighbourhood results – BQ-09](reports/BQ09_neighbourhood_results.csv)
- [Combined segment results – BQ-10](reports/BQ10_segment_results.csv)
- [Dataset information and setup](data/Dataset%20Information.md)
