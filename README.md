# NBFC Loan Portfolio & Collections Analysis
**Author:** Hitesh Sharma

## Overview
This project analyses a synthetic NBFC lending dataset exported from a Power BI model originally built as a Bajaj Finance-themed practice dashboard. It does not represent actual Bajaj Finance customers, financial results or operations.

## Tools
Python, Pandas, Matplotlib, SQLite and Power BI (source model).

## Data
Nine CSV tables, 452,318 records, January 2021–June 2026. The customer CSV omits names, email, birth dates and PIN codes for public sharing; customer IDs and all rows are retained. Other CSV contents are retained from the export with simpler filenames. No records were generated or imputed. See `Data_Dictionary.md`.

## Run the project
1. Clone or download the repository and open the project folder.
2. Run `python -m pip install -r requirements.txt`.
3. Open `NBFC_Analysis.ipynb` in Jupyter or VS Code and select Run All.
4. The notebook creates `nbfc.db` locally; `analysis.sql` contains eight queries for that database.

## Results (synthetic sample)
- 70,000 applications; 55,000 loans; 78.57% approval rate.
- ₹9,751.71 crore disbursed; ₹8,913.28 crore outstanding.
- 93.54% payment amount collection rate (sum paid / sum due).
- 1,930 loans in 90+ DPD (3.51% of all loan accounts).
- Loan Against Property is the largest product by disbursed principal (₹3,462.76 crore).

## Limitations
The data are synthetic and the final year is partial. Outstanding principal is not loss, and account-based DPD is not regulatory NPA. Collection actions may overlap with payments. No actual business performance or financial advice is claimed. The source Power BI file is not included in this repository.
