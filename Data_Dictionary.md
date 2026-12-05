# Data dictionary
All tables are from the synthetic Power BI export. Amounts are INR; 1 crore = 10,000,000 INR.

| CSV | Rows | Primary ID | Key fields / purpose |
|---|---:|---|---|
| customers | 50,000 | customer_id | employment_type, annual_income, credit_segment, geography |
| branches | 300 | branch_id | region, state, employee_count, active_flag |
| loan_products | 12 | product_id | product_name, category, loan amount/tenure limits |
| loan_applications | 70,000 | application_id | customer_id, product_id, branch_id, application_status, requested_amount |
| credit_assessments | 70,000 | assessment_id | application_id, Credit_score, risk_grade, Risk Level |
| loans | 55,000 | loan_id | application_id, principal_amount, outstanding_principal, dpd_bucket |
| payments | 190,000 | payment_id | loan_id, due_date, payment_date, amount_due, amount_paid, payment_status |
| collection_actions | 15,000 | action_id | loan_id, action_type, amount_collected, action_outcome |
| date_table | 2,006 | Date | Calendar attributes; exported Year Month Sort not used |

## Relationships
Applications reference customers, branches and products; credit assessments and loans reference applications; payments and collections reference loans. The notebook checks these seven links. `Pyment_mode` is corrected to `payment_mode` in the notebook and SQLite database. Customer name, email, date of birth and PIN code are omitted from the public CSV. Missing dates remain missing.
