-- Synthetic NBFC dataset. Amounts in INR crore where indicated.

-- 1. Applications by channel
SELECT channel, COUNT(*) AS applications,
       ROUND(100.0 * SUM(CASE WHEN application_status = 'Approved' THEN 1 ELSE 0 END) / COUNT(*), 2) AS approval_pct
FROM applications
GROUP BY channel
ORDER BY applications DESC;

-- 2. Rejection reasons
SELECT rejection_reason, COUNT(*) AS rejected
FROM applications
WHERE application_status = 'Rejected'
GROUP BY rejection_reason
ORDER BY rejected DESC;

-- 3. Applications by region
SELECT b.region, COUNT(*) AS applications
FROM applications a
JOIN branches b ON a.branch_id = b.branch_id
GROUP BY b.region
ORDER BY applications DESC;

-- 4. Product-wise disbursement
SELECT p.product_name, COUNT(*) AS loans,
       ROUND(SUM(l.principal_amount) / 10000000.0, 2) AS principal_cr
FROM loans l
JOIN applications a ON l.application_id = a.application_id
JOIN products p ON a.product_id = p.product_id
GROUP BY p.product_name
ORDER BY principal_cr DESC;

-- 5. Outstanding balance by DPD
SELECT dpd_bucket, COUNT(*) AS loans,
       ROUND(SUM(outstanding_principal) / 10000000.0, 2) AS outstanding_cr
FROM loans
GROUP BY dpd_bucket
ORDER BY outstanding_cr DESC;

-- 6. Payment collection by status
SELECT payment_status, COUNT(*) AS records,
       ROUND(SUM(amount_due) / 10000000.0, 2) AS due_cr,
       ROUND(SUM(amount_paid) / 10000000.0, 2) AS paid_cr
FROM payments
GROUP BY payment_status
ORDER BY records DESC;

-- 7. Average credit score by risk level
SELECT "Risk Level" AS risk_level, COUNT(*) AS assessments,
       ROUND(AVG(Credit_score), 2) AS avg_score
FROM credit
GROUP BY "Risk Level"
ORDER BY avg_score DESC;

-- 8. Collection actions
SELECT action_type, COUNT(*) AS actions,
       ROUND(SUM(amount_collected) / 10000000.0, 2) AS collected_cr
FROM collections
GROUP BY action_type
ORDER BY collected_cr DESC;
