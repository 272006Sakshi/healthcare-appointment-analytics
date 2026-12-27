# Dataset Information and Setup

This project uses the **Medical Appointment No Shows** dataset.

- **Source:** [Kaggle – Medical Appointment No Shows](https://www.kaggle.com/datasets/joniarroba/noshowappointments)
- **Original file name:** `KaggleV2-May-2016.csv`
- **Original shape:** 110,527 rows × 14 columns

## Local file placement

The raw and cleaned patient-level CSV files are not committed to this public repository.

1. Download the original dataset from Kaggle.
2. Place the original file at `data/raw/KaggleV2-May-2016.csv`.
3. Run `notebooks/02_data_cleaning.ipynb`; it exports the cleaned file to `data/cleaned/healthcare_appointments_cleaned.csv`.
4. Run `notebooks/03_exploratory_data_analysis.ipynb`.

The folders contain placeholder files so that the directory structure is present after cloning. The CSV files are excluded through `.gitignore`.

## Data handling notes

- The raw source file is kept unchanged.
- The cleaning notebook preserves appointment records, flags invalid negative lead times, and converts the single negative age value to missing.
- Five negative lead-time records are retained in the cleaned dataset and excluded only from lead-time-based analysis.
- The `Handcap` field values (0–4) are retained as supplied.
