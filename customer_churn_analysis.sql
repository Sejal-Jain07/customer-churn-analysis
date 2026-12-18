USE CustomerChurnAnalysis;
GO

CREATE TABLE Customers(
customerID VARCHAR(20) PRIMARY KEY,
gender VARCHAR(10) NOT NULL,
SeniorCitizen INT NOT NULL,
Partner VARCHAR(10) NOT NULL,
Dependents VARCHAR(10) NOT NULL,
tenure INT NOT NULL,
PhoneService VARCHAR(10) NOT NULL,
MultipleLines VARCHAR(10) NOT NULL,
InternetService VARCHAR(10) NOT NULL,
OnlineSecurity VARCHAR(10) NOT NULL,
OnlineBackup VARCHAR(10) NOT NULL,
DeviceProtection VARCHAR(10) NOT NULL,
TechSupport VARCHAR(10) NOT NULL,
StreamingTV VARCHAR(10) NOT NULL,
StreamingMovies	VARCHAR(10) NOT NULL,
Contract VARCHAR(30) NOT NULL,
PaperlessBilling VARCHAR(10) NOT NULL,
PaymentMethod VARCHAR(30) NOT NULL,
MonthlyCharges DECIMAL(10,2) NOT NULL,
TotalCharges DECIMAL(10,2) NOT NULL,
Churn VARCHAR(10) NOT NULL
)


ALTER TABLE Customers_Import
DROP COLUMN TenureGroup, MonthlyCharges_group;

-- count the total row
SELECT COUNT(*) AS TotalCustomers
FROM Customers_Import;

-- it will check datatype of all column
SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS --This is a built-in SQL Server view that provides information about the columns in your database tables.
WHERE TABLE_NAME = 'Customers_Import'
ORDER BY ORDINAL_POSITION; --This tells SQL Server the position or order of a column in a table.

-- count null values
SELECT COUNT(*) AS NullCount
FROM Customers_Import
WHERE TotalCharges IS NULL;

-- To find duplicate customer IDs, we need to:
--1. Group rows that have the same customerID.
--2. Count how many times each ID appears.
--3. Keep only IDs appearing more than once.
SELECT customerID, COUNT(*) AS ID_Count
FROM Customers_Import
GROUP BY customerID
HAVING COUNT(*) > 1;

-- It will count all mentioned column
SELECT
COUNT(*) AS TotalRows,
COUNT(customerID) AS CustomerIDs,
COUNT(gender) AS Gender,
COUNT(tenure) AS Tenure,
COUNT(MonthlyCharges) AS MonthlyCharges,
COUNT(TotalCharges) AS TotalCharges,
COUNT(Churn) AS Churn
FROM Customers_Import;

-- Check NULL values across all 21 columns
SELECT 
COUNT(*) AS NullCount
FROM Customers_Import
WHERE customerID IS NULL
OR gender IS NULL
OR SeniorCitizen IS NULL
OR Partner IS NULL
OR Dependents IS NULL
OR tenure IS NULL
OR PhoneService IS NULL
OR MultipleLines IS NULL
OR InternetService IS NULL
OR OnlineSecurity IS NULL
OR OnlineBackup IS NULL
OR DeviceProtection IS NULL
OR TechSupport IS NULL
OR StreamingTV IS NULL
OR StreamingMovies IS NULL
OR Contract IS NULL
OR PaperlessBilling IS NULL
OR PaymentMethod IS NULL
OR MonthlyCharges IS NULL
OR TotalCharges IS NULL
OR Churn IS NULL;

/*Next task: Verify the Churn column values
Check which distinct values are present in the Churn column and how many records belong to each value.
Your goal: Confirm that the column contains only Yes and No, and count each group.
Try writing the SQL query yourself. I won't give you the code unless you ask.*/

SELECT Churn, COUNT(*) AS CustomerCount
FROM Customers_Import
GROUP BY Churn;

/* Next task: Verify the Contract column
Check the distinct contract types and count the customers in each category.

Expected categories:
- Month-to-month
- One year
- Two year */
SELECT Contract, COUNT(*) AS ContractCount
FROM Customers_Import
GROUP BY Contract;

--Next task: Verify InternetService
--Check the distinct values in InternetService and count customers in each category.
SELECT InternetService, COUNT(*) AS InternetServiceCount
FROM Customers_Import
GROUP BY InternetService;
 
-- verify all data
SELECT PaymentMethod, COUNT(*) AS PaymentMethodCount
FROM Customers_Import
GROUP BY PaymentMethod;

SELECT gender, COUNT(*) AS genderCount
FROM Customers_Import
GROUP BY gender;
 
SELECT SeniorCitizen, COUNT(*) AS SeniorCitizenCount
FROM Customers_Import
GROUP BY SeniorCitizen;
 
SELECT Partner, COUNT(*) AS PartnerCount
FROM Customers_Import
GROUP BY Partner;
 
SELECT Dependents, COUNT(*) AS DependentsCount
FROM Customers_Import
GROUP BY Dependents;
 
SELECT PhoneService, COUNT(*) AS PhoneServiceCount
FROM Customers_Import
GROUP BY PhoneService;
 
SELECT MultipleLines, COUNT(*) AS MultipleLinesCount
FROM Customers_Import
GROUP BY MultipleLines;
 
SELECT OnlineSecurity, COUNT(*) AS OnlineSecurityCount
FROM Customers_Import
GROUP BY OnlineSecurity;
 
SELECT OnlineBackup, COUNT(*) AS OnlineBackupCount
FROM Customers_Import
GROUP BY OnlineBackup;
 
SELECT DeviceProtection, COUNT(*) AS DeviceProtectionCount
FROM Customers_Import
GROUP BY DeviceProtection;
 
SELECT TechSupport, COUNT(*) AS TechSupportCount
FROM Customers_Import
GROUP BY TechSupport;
 
SELECT StreamingTV, COUNT(*) AS StreamingTVCount
FROM Customers_Import
GROUP BY StreamingTV;
 
SELECT StreamingMovies, COUNT(*) AS StreamingMoviesCount
FROM Customers_Import
GROUP BY StreamingMovies;
 
SELECT PaperlessBilling, COUNT(*) AS PaperlessBillingCount
FROM Customers_Import
GROUP BY PaperlessBilling;
 
-- Task 5 — Basic SQL queries
SELECT customerID, gender, tenure, Churn
FROM Customers_Import;

SELECT customerID, Contract, MonthlyCharges, Churn
FROM Customers_Import
WHERE Churn = 'Yes';

SELECT customerID, Contract, MonthlyCharges, Churn
FROM Customers_Import
WHERE Churn = 'Yes' AND Contract = 'Month-to-month';

SELECT customerID, Contract, MonthlyCharges, Churn
FROM Customers_Import
WHERE MonthlyCharges > 80;

SELECT customerID, Contract, MonthlyCharges, Churn
FROM Customers_Import
WHERE MonthlyCharges BETWEEN 50 AND 100;

SELECT customerID, PaymentMethod, MonthlyCharges, Churn
FROM Customers_Import
WHERE PaymentMethod IN('Electronic check', 'Mailed check');

SELECT customerID, Contract, MonthlyCharges, Churn
FROM Customers_Import
WHERE Contract != 'Month-to-month';

SELECT customerID, TotalCharges
FROM Customers_Import
WHERE TotalCharges IS NULL;

SELECT customerID, Contract, MonthlyCharges, Churn
FROM Customers_Import
ORDER BY MonthlyCharges DESC;

SELECT customerID, Contract, MonthlyCharges, Churn
FROM Customers_Import
ORDER BY Contract ASC, MonthlyCharges DESC;

-- Step 6: Customer Churn Analysis

--Find the total number of customers in each contract type, along with the average monthly charge for each contract type.
SELECT Contract, COUNT(Contract) AS CUSTOMERS, AVG(MonthlyCharges) AS AVGCharge
FROM Customers_Import
GROUP BY Contract;

-- Which contract type has the highest churn rate?
SELECT
    Contract,
    COUNT(*) AS TotalCustomers,
    SUM(CASE
        WHEN Churn = 'Yes' THEN 1
        ELSE 0
    END) AS ChurnedCustomers,
    CAST(
        SUM(CASE
            WHEN Churn = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS ChurnRate
FROM Customers_Import
GROUP BY Contract;

--Which payment method has the highest customer churn rate
SELECT
PaymentMethod,
COUNT(*) AS TotalCustomers,
SUM(CASE
WHEN Churn = 'Yes' THEN 1
ELSE 0
END) AS ChurnedCustomers,
CAST(
SUM(CASE
WHEN Churn = 'Yes' THEN 1
ELSE 0
END) * 100.0 / COUNT(*)
AS DECIMAL(10,2)) AS Churn_rate
FROM Customers_Import
GROUP BY PaymentMethod;

-- Which internet service category has the highest churn rate?
SELECT
InternetService,
COUNT(*) AS TotalCustomers,
SUM(CASE
WHEN Churn = 'Yes' THEN 1
ELSE 0
END) AS ChurnedCustomers,
CAST(
SUM(CASE
WHEN Churn = 'Yes' THEN 1
ELSE 0
END) * 100.0 / COUNT(*)
AS DECIMAL(10,2)) AS Churn_rate
FROM Customers_Import
GROUP BY InternetService;

-- Which customer tenure group has the highest churn rate
SELECT
CASE
WHEN tenure BETWEEN 0 AND 12 THEN 'New customers'
WHEN tenure BETWEEN 13 AND 24 THEN 'Early stage'
WHEN tenure BETWEEN 25 AND 36 THEN 'Mid-term'
WHEN tenure BETWEEN 37 AND 48 THEN 'Long-term'
ELSE 'Loyal customers' 
END AS TenureGroup,
COUNT(*) AS TotalCustomers,
SUM(CASE
WHEN Churn = 'Yes' THEN 1
ELSE 0
END) AS ChurnedCustomers,
CAST(
SUM(CASE
WHEN Churn = 'Yes' THEN 1
ELSE 0
END) * 100.0 / COUNT(*)
AS DECIMAL(10,2)) AS Churn_rate
FROM Customers_Import
GROUP BY 
CASE
WHEN tenure BETWEEN 0 AND 12 THEN 'New customers'
WHEN tenure BETWEEN 13 AND 24 THEN 'Early stage'
WHEN tenure BETWEEN 25 AND 36 THEN 'Mid-term'
WHEN tenure BETWEEN 37 AND 48 THEN 'Long-term'
ELSE 'Loyal customers' 
END;

-- Do senior citizens have a higher churn rate than non-senior customers?
SELECT
SeniorCitizen,
COUNT(*) AS TotalCustomers,
SUM(CASE
WHEN Churn = 'Yes' THEN 1
ELSE 0
END) AS ChurnedCustomers,
CAST(
SUM(CASE
WHEN Churn = 'Yes' THEN 1
ELSE 0
END) * 100.0 / COUNT(*)
AS DECIMAL(10,2)) AS Churn_rate
FROM Customers_Import
GROUP BY SeniorCitizen;


--Calculate the churn rate by OnlineSecurity
SELECT
OnlineSecurity,
COUNT(*) AS TotalCustomers,
SUM(CASE
WHEN Churn = 'Yes' THEN 1
ELSE 0
END) AS ChurnedCustomers,
CAST(
SUM(CASE
WHEN Churn = 'Yes' THEN 1
ELSE 0
END) * 100.0 / COUNT(*)
AS DECIMAL(10,2)) AS Churn_rate
FROM Customers_Import
GROUP BY OnlineSecurity;

-- Churn rate by multiple customer segments. Analyse churn using two columns together: Contract and InternetService
SELECT
Contract,
InternetService,
COUNT(*) AS TotalCustomers,
SUM(CASE
WHEN Churn = 'Yes' THEN 1
ELSE 0
END) AS ChurnedCustomers,
CAST(
SUM(CASE
WHEN Churn = 'Yes' THEN 1
ELSE 0
END) * 100.0 / COUNT(*)
AS DECIMAL(10,2)) AS Churn_rate
FROM Customers_Import
GROUP BY Contract, InternetService;

-- Task 7: Advanced Business Queries and Insights

--The business wants to understand how much monthly revenue it is losing from customers who have churned.
SELECT 
Contract,
COUNT(Churn) AS ChurnedCustomer,
SUM(MonthlyCharges) AS TotalMonthlyCharges,
AVG(MonthlyCharges) AS AVGMonthlyCharges

FROM Customers_Import
WHERE Churn = 'Yes'
GROUP BY Contract;

--Now analyse which payment methods are associated with the most churned customers within each contract type.
SELECT 
Contract,
PaymentMethod,
COUNT(Churn) AS ChurnedCustomer,
SUM(MonthlyCharges) TotalMonthlyCharges
FROM Customers_Import
WHERE Churn = 'Yes'
GROUP BY Contract, PaymentMethod;

-- Churn rate by contract and internet service
SELECT 
Contract,
InternetService,
COUNT(*),
SUM(
CASE 
WHEN Churn = 'Yes' THEN 1
ELSE 0
END) AS ChurnedCustomer,
CAST(
SUM(
CASE 
WHEN Churn = 'Yes' THEN 1
ELSE 0
END) * 100.0/ COUNT(*) 
AS DECIMAL(10,2)) AS ChurnRate
FROM Customers_Import
GROUP BY Contract, InternetService;

-- Churn by customer tenure and contract type
SELECT 
Contract,
CASE
WHEN tenure BETWEEN 0 AND 12 THEN 'New customers'
WHEN tenure BETWEEN 13 AND 24 THEN 'Early stage'
WHEN tenure BETWEEN 25 AND 36 THEN 'Mid-term'
WHEN tenure BETWEEN 37 AND 48 THEN 'Long-term'
ELSE 'Loyal customers' 
END AS TenureGroup,
COUNT(*),
SUM(
CASE 
WHEN Churn = 'Yes' THEN 1
ELSE 0
END) AS ChurnedCustomer,
CAST(
SUM(
CASE 
WHEN Churn = 'Yes' THEN 1
ELSE 0
END) * 100.0/ COUNT(*) 
AS DECIMAL(10,2)) AS ChurnRate
FROM Customers_Import
GROUP BY Contract, 
CASE
WHEN tenure BETWEEN 0 AND 12 THEN 'New customers'
WHEN tenure BETWEEN 13 AND 24 THEN 'Early stage'
WHEN tenure BETWEEN 25 AND 36 THEN 'Mid-term'
WHEN tenure BETWEEN 37 AND 48 THEN 'Long-term'
ELSE 'Loyal customers' 
END;

--Now investigate whether customers paying higher monthly charges are more likely to churn.
SELECT  
Churn,
COUNT(*),
AVG(MonthlyCharges) AS AVGmonthlycharges,
MIN(MonthlyCharges) AS MINmonthlycharges,
MAX(MonthlyCharges) AS MAXmonthlycharges
FROM Customers_Import
GROUP BY Churn;

-- Analyse whether churn patterns differ across payment methods and paperless billing preferences.
SELECT
PaperlessBilling,
PaymentMethod,
COUNT(*) AS TotalCustomers,
SUM(CASE
WHEN Churn = 'Yes' THEN 1
ELSE 0
END) AS ChurnedCustomers,
CAST(
SUM(CASE
WHEN Churn = 'Yes' THEN 1
ELSE 0
END) * 100.0 / COUNT(*)
AS DECIMAL(10,2)) AS Churn_rate
FROM Customers_Import
GROUP BY PaymentMethod, PaperlessBilling;

--Let's investigate the total amount customers have paid over their lifetime.
SELECT
Contract,
COUNT(*) AS TotalCustomers,
AVG(tenure),
AVG(TotalCharges),
SUM(TotalCharges)
FROM Customers_Import
GROUP BY Contract;

-- Find customers who meet all three conditions:
--Contract = Month-to-month
--InternetService = Fiber optic
-- OnlineSecurity = No
SELECT 
Contract,
InternetService, 
OnlineSecurity,
COUNT(*) AS TotalCustomers,
SUM(
CASE
WHEN Churn = 'Yes' THEN 1
ELSE 0
END) AS Churned_customers,
CAST(
SUM(
CASE
WHEN Churn = 'Yes' THEN 1
ELSE 0
END) * 100.0 / COUNT(*)
AS decimal(10, 2)) AS ChurnRate,
AVG(MonthlyCharges) As AvgMonthlyCharges
FROM Customers_Import
WHERE Contract = 'Month-to-month' AND InternetService = 'Fiber optic' AND OnlineSecurity = 'No'
GROUP BY Contract, InternetService, OnlineSecurity;


--Task 8: Validate SQL Findings Against Python.

--Question 1: Overall churn validation
SELECT Churn, COUNT(CHURN)
FROM Customers_Import
GROUP BY Churn;

-- Question 2: Validate churn rate by contract
SELECT Contract, COUNT(Contract),
CAST(
SUM(CASE
WHEN Churn = 'Yes' THEN 1
ELSE 0
END) * 100.0 / COUNT(*)
As decimal(10, 2))AS ChurnRate
FROM Customers_Import
GROUP BY Contract;

--Validate churn rate by Payment Method
SELECT PaymentMethod, COUNT(PaymentMethod),
CAST(
SUM(CASE
WHEN Churn = 'Yes' THEN 1
ELSE 0
END) * 100.0 / COUNT(*)
As decimal(10, 2))AS ChurnRate
FROM Customers_Import
GROUP BY PaymentMethod;

--Validate churn rate by Internet Service
SELECT InternetService, COUNT(InternetService),
CAST(
SUM(CASE
WHEN Churn = 'Yes' THEN 1
ELSE 0
END) * 100.0 / COUNT(*)
As decimal(10, 2))AS ChurnRate
FROM Customers_Import
GROUP BY InternetService;

--Validate churn rate by Tenure Group
SELECT 
CASE
WHEN tenure BETWEEN 0 AND 12 THEN 'New customers'
WHEN tenure BETWEEN 13 AND 24 THEN 'Early stage'
WHEN tenure BETWEEN 25 AND 36 THEN 'Mid-term'
WHEN tenure BETWEEN 37 AND 48 THEN 'Long-term'
ELSE 'Loyal customers' 
END AS TENUREGROUP,  
COUNT(*),
CAST(
SUM(CASE
WHEN Churn = 'Yes' THEN 1
ELSE 0
END) * 100.0 / COUNT(*)
As decimal(10, 2))AS ChurnRate
FROM Customers_Import
GROUP BY 
CASE
WHEN tenure BETWEEN 0 AND 12 THEN 'New customers'
WHEN tenure BETWEEN 13 AND 24 THEN 'Early stage'
WHEN tenure BETWEEN 25 AND 36 THEN 'Mid-term'
WHEN tenure BETWEEN 37 AND 48 THEN 'Long-term'
ELSE 'Loyal customers' 
END;

--Validate churn rate by SeniorCitizen
SELECT SeniorCitizen, COUNT(SeniorCitizen),
CAST(
SUM(CASE
WHEN Churn = 'Yes' THEN 1
ELSE 0
END) * 100.0 / COUNT(*)
As decimal(10, 2))AS ChurnRate
FROM Customers_Import
GROUP BY SeniorCitizen;

--Question 7 — Validate churn rate by OnlineSecurity
SELECT OnlineSecurity, COUNT(OnlineSecurity),
CAST(
SUM(CASE
WHEN Churn = 'Yes' THEN 1
ELSE 0
END) * 100.0 / COUNT(*)
As decimal(10, 2))AS ChurnRate
FROM Customers_Import
GROUP BY OnlineSecurity;

--Question 8 — Final validation: Churn by Contract + Internet Service
SELECT Contract, InternetService,
CAST(
SUM(CASE
WHEN Churn = 'Yes' THEN 1
ELSE 0
END) * 100.0 / COUNT(*)
As decimal(10, 2))AS ChurnRate
FROM Customers_Import
GROUP BY Contract, InternetService;