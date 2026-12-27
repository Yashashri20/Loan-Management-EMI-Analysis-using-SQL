
CREATE DATABASE Loan_Management_DB;

USE Loan_Management_DB;

SHOW DATABASES;


USE Loan_Management_DB;

SHOW TABLES;

SELECT COUNT(*)
FROM loan_data_raw;

SELECT *
FROM loan_data_raw
LIMIT 10;
describe loan_data_raw;

SELECT
    ID,
    COUNT(*) AS duplicate_count
FROM loan_data_raw
GROUP BY ID
HAVING COUNT(*) > 1;

SELECT
    COUNT(*) AS total_records,
    SUM(ID IS NULL) AS missing_ID,
    SUM(member_id IS NULL) AS missing_member_id,
    SUM(loan_amount IS NULL) AS missing_loan_amount,
    SUM(annual_income IS NULL) AS missing_income,
    SUM(installment IS NULL) AS missing_installment,
    SUM(loan_status IS NULL) AS missing_loan_status,
    SUM(ID IS NULL) AS missing_ID,
    SUM(address_state IS NULL) AS missing_state,
    SUM(application_type IS NULL) AS missing_application,
    SUM(emp_length IS NULL) AS missing_emp_length,
    SUM(emp_title IS NULL) AS missing_emp_title,
    SUM(grade IS NULL) AS missing_grade,
    SUM(home_ownership IS NULL) AS missing_home,
    SUM(issue_date IS NULL) AS missing_issue_date,
    SUM(last_credit_pull_date IS NULL) AS missing_credit_date,
    SUM(last_payment_date IS NULL) AS missing_payment_date,
    SUM(loan_status IS NULL) AS missing_status,
    SUM(next_payment_date IS NULL) AS missing_next_payment,
    SUM(member_id IS NULL) AS missing_member_id,
    SUM(purpose IS NULL) AS missing_purpose,
    SUM(sub_grade IS NULL) AS missing_subgrade,
    SUM(term IS NULL) AS missing_term,
    SUM(verification_status IS NULL) AS missing_verification,
    SUM(annual_income IS NULL) AS missing_income,
    SUM(dti IS NULL) AS missing_dti,
    SUM(installment IS NULL) AS missing_installment,
    SUM(int_rate IS NULL) AS missing_interest,
    SUM(loan_amount IS NULL) AS missing_loan_amount,
    SUM(total_acc IS NULL) AS missing_accounts,
    SUM(total_payment IS NULL) AS missing_total_payment
FROM loan_data_raw;

SELECT
    COUNT(*) AS empty_emp_titles
FROM loan_data_raw
WHERE emp_title = ''
   OR TRIM(emp_title) = '';
   
   
   CREATE TABLE loan_data_clean
LIKE loan_data_raw;
   
   
   INSERT INTO loan_data_clean
SELECT *
FROM loan_data_raw;

   UPDATE loan_data_clean
SET emp_title = 'Not Provided'
WHERE emp_title IS NULL
   OR TRIM(emp_title) = '';
   
   
   CREATE TABLE loan_data_final AS
SELECT
    ID,
    address_state,
    application_type,
    emp_length,
    emp_title,
    grade,
    home_ownership,

    STR_TO_DATE(issue_date, '%d-%m-%Y')
        AS issue_date,

    STR_TO_DATE(last_credit_pull_date, '%d-%m-%Y')
        AS last_credit_pull_date,

    STR_TO_DATE(last_payment_date, '%d-%m-%Y')
        AS last_payment_date,

    STR_TO_DATE(next_payment_date, '%d-%m-%Y')
        AS next_payment_date,

    member_id,
    purpose,
    sub_grade,
    term,
    verification_status,
    annual_income,
    dti,
    installment,
    int_rate,
    loan_amount,
    total_acc,
    total_payment

FROM loan_data_clean;

SELECT
    issue_date,
    last_payment_date,
    next_payment_date,
    last_credit_pull_date
FROM loan_data_final
LIMIT 10;

DESCRIBE loan_data_final;
SELECT
    member_id,
    COUNT(ID) AS total_loans
FROM loan_data_final
GROUP BY member_id
HAVING COUNT(ID) > 1;
SELECT COUNT(DISTINCT member_id)
AS unique_customers
FROM loan_data_final;
SELECT COUNT(*) AS total_loans
FROM loan_data_final;

SELECT
    COUNT(*) AS total_loans,
    COUNT(member_id) AS loans_with_customer,
    COUNT(DISTINCT member_id) AS unique_customers
FROM loan_data_final;

SELECT
    COUNT(ID) AS total_loans,
    SUM(loan_amount) AS total_loan_amount,
    ROUND(AVG(loan_amount), 2) AS average_loan_amount,
    MIN(loan_amount) AS smallest_loan,
    MAX(loan_amount) AS largest_loan
FROM loan_data_final;

select * from loan_data_final limit 5;
SHOW COLUMNS FROM loan_data_final LIKE 'loan_status';
SHOW COLUMNS FROM loan_data_final;
select loan_status from loan_data_final;

SELECT
    ID,
    loan_status,
    loan_amount,
    total_payment
FROM loan_data_final
LIMIT 10;
SELECT
    loan_status,
    COUNT(ID) AS total_loans,
    ROUND(
        COUNT(ID) * 100.0 / (SELECT COUNT(*) FROM loan_data_final),
        2
    ) AS percentage
FROM loan_data_final
GROUP BY loan_status
ORDER BY total_loans DESC;
SELECT
    COUNT(*) AS total_records,
    COUNT(r.loan_status) AS records_with_status
FROM loan_data_final f
JOIN loan_data_raw r
    ON f.ID = r.ID;
    
    ALTER TABLE loan_data_final
ADD COLUMN loan_status TEXT;

CREATE TABLE loan_data_final_backup AS
SELECT *
FROM loan_data_final;
drop database Loan_Management_DB;
drop table  loan_data_final;
select*from loan_data_clean limit 3 ;
desc loan_data_clean;


SELECT 
    issue_date,
    STR_TO_DATE(issue_date, '%d-%m-%Y') AS converted_date
FROM
    loan_data_clean
LIMIT 10;

CREATE TABLE loan_data_final AS
SELECT
    ID,
    address_state,
    application_type,
    emp_length,
    emp_title,
    grade,
    home_ownership,

    STR_TO_DATE(issue_date, '%d-%m-%Y') AS issue_date,

    STR_TO_DATE(last_credit_pull_date, '%d-%m-%Y')
        AS last_credit_pull_date,

    STR_TO_DATE(last_payment_date, '%d-%m-%Y')
        AS last_payment_date,

    loan_status,

    STR_TO_DATE(next_payment_date, '%d-%m-%Y')
        AS next_payment_date,

    member_id,
    purpose,
    sub_grade,
    term,
    verification_status,
    annual_income,
    dti,
    installment,
    int_rate,
    loan_amount,
    total_acc,
    total_payment

FROM loan_data_clean;
SELECT COUNT(*) AS total_columns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = DATABASE()
AND TABLE_NAME = 'loan_data_final';
DESCRIBE loan_data_final;
----------------------------------------------------------------------

SELECT
    COUNT(ID) AS total_loan_applications,
    SUM(loan_amount) AS total_loan_amount,
    ROUND(AVG(loan_amount), 2) AS average_loan_amount,
    MIN(loan_amount) AS minimum_loan_amount,
    MAX(loan_amount) AS maximum_loan_amount,
    SUM(total_payment) AS total_amount_received
FROM loan_data_final;

SELECT
    loan_status,
    COUNT(*) AS total_loans,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM loan_data_final), 2
    ) AS loan_percentage
FROM loan_data_final
GROUP BY loan_status
ORDER BY total_loans DESC;

SELECT
    loan_status,
    COUNT(*) AS total_loans,
    SUM(loan_amount) AS total_loan_amount,
    ROUND(AVG(loan_amount), 2) AS average_loan_amount,
    SUM(total_payment) AS total_amount_received
FROM loan_data_final
GROUP BY loan_status
ORDER BY total_loan_amount DESC;

SELECT
    loan_status,
    SUM(loan_amount) AS total_loan_amount,
    SUM(total_payment) AS total_payment_received,
    ROUND(
        SUM(total_payment) * 100.0 /
        NULLIF(SUM(loan_amount), 0), 2
    ) AS payment_to_loan_percentage
FROM loan_data_final
GROUP BY loan_status;
-----
SELECT
    loan_status,
    COUNT(*) AS total_loans,
    ROUND(AVG(installment), 2) AS average_installment,
    MIN(installment) AS minimum_installment,
    MAX(installment) AS maximum_installment,
    SUM(installment) AS total_monthly_installment_amount
FROM loan_data_final
GROUP BY loan_status;

SELECT
    purpose,
    COUNT(*) AS total_loans,
    SUM(loan_amount) AS total_loan_amount,
    ROUND(AVG(loan_amount), 2) AS average_loan_amount
FROM loan_data_final
GROUP BY purpose
ORDER BY total_loan_amount DESC;