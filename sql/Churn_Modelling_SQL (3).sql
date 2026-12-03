-- CHURN MODELLING

-- Create table
CREATE TABLE IF NOT EXISTS churn (
    RowNumber INTEGER,
    CustomerId INTEGER PRIMARY KEY,
    Surname TEXT,
    CreditScore INTEGER,
    Geography TEXT,
    Gender TEXT,
    Age INTEGER,
    Tenure INTEGER,
    Balance REAL,
    NumOfProducts INTEGER,
    HasCrCard INTEGER,
    IsActiveMember INTEGER,
    EstimatedSalary REAL,
    Exited INTEGER
);

-- Check the columns
PRAGMA table_info(churn);

-- Check the total number of customers
SELECT COUNT(*) AS total_customers FROM churn;

-- View the full dataset
SELECT * FROM churn;

-- Select required columns
SELECT CustomerId, Geography, Gender, Age, Exited
FROM churn;

-- Use DISTINCT
SELECT DISTINCT Geography FROM churn;
SELECT DISTINCT Gender FROM churn;

-- Use aliases
SELECT CustomerId AS "CUSTOMER ID",
       CreditScore AS "CREDIT SCORE",
       EstimatedSalary AS "SALARY"
FROM churn;

-- Use mathematical operators
SELECT CustomerId, Balance, EstimatedSalary,
       Balance + EstimatedSalary AS total_amount
FROM churn;

-- Use WHERE clause
-- Customers who exited
SELECT CustomerId, Geography, Age, Exited
FROM churn
WHERE Exited = 1;

-- Customers who did not exit
SELECT CustomerId, Geography, Age, Exited
FROM churn
WHERE Exited = 0;

-- Customers from Germany
SELECT CustomerId, Geography, Age, Exited
FROM churn
WHERE Geography = 'Germany';

-- Active members
SELECT CustomerId, Age, IsActiveMember
FROM churn
WHERE IsActiveMember = 1;

-- Customers with a credit card
SELECT CustomerId, HasCrCard
FROM churn
WHERE HasCrCard = 1;

-- Count customers who exited
SELECT COUNT(*) AS exited_customers
FROM churn
WHERE Exited = 1;

-- Count customers who did not exit
SELECT COUNT(*) AS retained_customers
FROM churn
WHERE Exited = 0;

-- Count customers from each geography using separate filters
SELECT COUNT(*) AS france_customers
FROM churn
WHERE Geography = 'France';

SELECT COUNT(*) AS germany_customers
FROM churn
WHERE Geography = 'Germany';

SELECT COUNT(*) AS spain_customers
FROM churn
WHERE Geography = 'Spain';
