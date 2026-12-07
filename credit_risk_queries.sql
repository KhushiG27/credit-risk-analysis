-- Credit Risk Analysis - SQL Queries
-- Dataset: Credit Risk Dataset (Kaggle)
-- Tool: SQLite

-- Q1: Default rate by loan grade
SELECT loan_grade,
       ROUND(AVG(loan_status)*100, 2) AS default_rate,
       COUNT(*) AS total_loans
FROM credit_risk
GROUP BY loan_grade
ORDER BY loan_grade;

-- Q2: Average interest rate for defaulted vs non-defaulted
SELECT loan_status,
       ROUND(AVG(loan_int_rate), 2) AS avg_interest_rate
FROM credit_risk
GROUP BY loan_status;

-- Q3: Which loan purpose has highest default rate
SELECT loan_intent,
       ROUND(AVG(loan_status)*100, 2) AS default_rate,
       COUNT(*) AS total_loans
FROM credit_risk
GROUP BY loan_intent
ORDER BY default_rate DESC;

-- Q4: Default rate by home ownership
SELECT person_home_ownership,
       ROUND(AVG(loan_status)*100, 2) AS default_rate,
       COUNT(*) AS total_loans
FROM credit_risk
GROUP BY person_home_ownership
ORDER BY default_rate DESC;

-- Q5: Default rate by income bracket
SELECT
    CASE
        WHEN person_income < 30000 THEN 'Low (<30k)'
        WHEN person_income BETWEEN 30000 AND 70000 THEN 'Medium (30k-70k)'
        ELSE 'High (>70k)'
    END AS income_bracket,
    ROUND(AVG(loan_status)*100, 2) AS default_rate,
    COUNT(*) AS total_loans
FROM credit_risk
GROUP BY income_bracket
ORDER BY default_rate DESC;

-- Q6: Default rate by debt-to-income ratio
SELECT
    CASE
        WHEN loan_percent_income < 0.2 THEN 'Low (<20%)'
        WHEN loan_percent_income BETWEEN 0.2 AND 0.4 THEN 'Medium (20-40%)'
        ELSE 'High (>40%)'
    END AS debt_to_income,
    ROUND(AVG(loan_status)*100, 2) AS default_rate,
    COUNT(*) AS total_loans
FROM credit_risk
GROUP BY debt_to_income
ORDER BY default_rate DESC;

-- Q7: Default rate by employment length
SELECT
    CASE
        WHEN person_emp_length < 2 THEN 'New (< 2 yrs)'
        WHEN person_emp_length BETWEEN 2 AND 5 THEN 'Mid (2-5 yrs)'
        ELSE 'Experienced (5+ yrs)'
    END AS emp_bucket,
    ROUND(AVG(loan_status)*100, 2) AS default_rate,
    COUNT(*) AS total_loans
FROM credit_risk
GROUP BY emp_bucket
ORDER BY default_rate DESC;

-- Q8: Default rate top 10% income earners vs rest
SELECT
    CASE
        WHEN person_income >= 120000 THEN 'Top 10%'
        ELSE 'Bottom 90%'
    END AS income_group,
    ROUND(AVG(loan_status)*100, 2) AS default_rate,
    COUNT(*) AS total_loans
FROM credit_risk
GROUP BY income_group;

-- Q9: Previous default history impact
SELECT cb_person_default_on_file,
       ROUND(AVG(loan_status)*100, 2) AS default_rate,
       COUNT(*) AS total_loans
FROM credit_risk
GROUP BY cb_person_default_on_file;

-- Q10: Loan grade summary
SELECT loan_grade,
       ROUND(AVG(loan_amnt), 2) AS avg_loan_amount,
       ROUND(AVG(loan_int_rate), 2) AS avg_interest_rate,
       ROUND(AVG(loan_status)*100, 2) AS default_rate
FROM credit_risk
GROUP BY loan_grade
ORDER BY loan_grade;
