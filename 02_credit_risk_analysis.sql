-- Create a database
CREATE DATABASE german_credit;

-- Preview the imported data
SELECT TOP 5 *
FROM dbo.credit_data;

-- Check the total number of records
SELECT COUNT(*) AS total_records
FROM dbo.credit_data;

-- Calculate overall credit KPIs
SELECT
    COUNT(*) AS total_records,
    SUM(credit_amount) AS total_credit_amount,
    AVG(CAST(credit_amount AS DECIMAL(12,2))) AS avg_credit_amount,
    AVG(CAST(age AS DECIMAL(10,2))) AS avg_age,
    AVG(CAST(duration AS DECIMAL(10,2))) AS avg_duration
FROM dbo.credit_data;

-- Analyze credit risk distribution
SELECT
    risk,
    COUNT(*) AS total_records,
    ROUND(COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM dbo.credit_data), 2) AS percentage
FROM dbo.credit_data
GROUP BY risk;

-- Compare credit amounts by risk category
SELECT
    risk,
    COUNT(*) AS total_records,
    SUM(credit_amount) AS total_credit_amount,
    ROUND(AVG(CAST(credit_amount AS DECIMAL(12,2))), 2) AS avg_credit_amount
FROM dbo.credit_data
GROUP BY risk;

#Do customers with bad credit risk have higher average credit amounts than customers with good credit risk?

-- Analyze credit demand by purpose
SELECT
    purpose,
    COUNT(*) AS total_records,
    SUM(credit_amount) AS total_credit_amount,
    AVG(CAST(credit_amount AS DECIMAL(12,2))) AS avg_credit_amount
FROM dbo.credit_data
GROUP BY purpose
ORDER BY total_records DESC;

-- Calculate bad credit risk rate by purpose
SELECT
    purpose,
    COUNT(*) AS total_records,
    SUM(CASE WHEN risk = 'bad' THEN 1 ELSE 0 END) AS bad_risk_count,
    ROUND(AVG(CASE WHEN risk = 'bad' THEN 100.0 ELSE 0.0 END), 2) AS bad_risk_rate
FROM dbo.credit_data
GROUP BY purpose
ORDER BY bad_risk_rate DESC;

-- Analyze credit risk by age group
SELECT
    CASE
        WHEN age < 25 THEN 'Under 25'
        WHEN age < 35 THEN '25-34'
        WHEN age < 45 THEN '35-44'
        WHEN age < 55 THEN '45-54'
        ELSE '55+'
    END AS age_group,
    COUNT(*) AS total_records,
    ROUND(AVG(CASE WHEN risk = 'bad' THEN 100.0 ELSE 0.0 END), 2) AS bad_risk_rate
FROM dbo.credit_data
GROUP BY
    CASE
        WHEN age < 25 THEN 'Under 25'
        WHEN age < 35 THEN '25-34'
        WHEN age < 45 THEN '35-44'
        WHEN age < 55 THEN '45-54'
        ELSE '55+'
    END
ORDER BY bad_risk_rate DESC;

-- Analyze credit risk by housing status
SELECT
    housing,
    COUNT(*) AS total_records,
    SUM(CASE WHEN risk = 'bad' THEN 1 ELSE 0 END) AS bad_risk_count,
    ROUND(AVG(CASE WHEN risk = 'bad' THEN 100.0 ELSE 0.0 END), 2) AS bad_risk_rate
FROM dbo.credit_data
GROUP BY housing
ORDER BY bad_risk_rate DESC;

-- Analyze credit risk by saving account category
SELECT
    saving_accounts,
    COUNT(*) AS total_records,
    SUM(CASE WHEN risk = 'bad' THEN 1 ELSE 0 END) AS bad_risk_count,
    ROUND(AVG(CASE WHEN risk = 'bad' THEN 100.0 ELSE 0.0 END), 2) AS bad_risk_rate
FROM dbo.credit_data
GROUP BY saving_accounts
ORDER BY bad_risk_rate DESC;

-- Analyze credit risk by checking account category
SELECT
    checking_account,
    COUNT(*) AS total_records,
    SUM(CASE WHEN risk = 'bad' THEN 1 ELSE 0 END) AS bad_risk_count,
    ROUND(AVG(CASE WHEN risk = 'bad' THEN 100.0 ELSE 0.0 END), 2) AS bad_risk_rate
FROM dbo.credit_data
GROUP BY checking_account
ORDER BY bad_risk_rate DESC;

-- Compare credit duration by risk category
SELECT
    risk,
    MIN(duration) AS min_duration,
    MAX(duration) AS max_duration,
    ROUND(AVG(CAST(duration AS DECIMAL(10,2))), 2) AS avg_duration
FROM dbo.credit_data
GROUP BY risk;

-- Identify records classified as bad credit risk
SELECT *
FROM dbo.credit_data
WHERE risk = 'bad'
ORDER BY credit_amount DESC;