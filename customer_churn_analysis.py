import pandas as pd

#load datset
df = pd.read_csv(r"C:\Users\sejal\OneDrive\Documents\sejal\Data analyst\Customer Churn Deep Dive + Action Plan\WA_Fn-UseC_-Telco-Customer-Churn.csv")
print(df.head())

#data inspection
print(df.shape) #To know the total number of rows and columns.
print(df.columns) #To understand which information is available in the dataset
print(df.dtypes) #To check whether each column has an appropriate data type
print(df.isna().sum()) #To check whether each column has an appropriate data type.
print(df.duplicated().sum()) #To identify repeated rows in the dataset.

#Data Cleaning and Preprocessing
# 3.1
numeric = pd.to_numeric(df['TotalCharges'], errors='coerce') # here pd.to_numeric will convert total charges to int value and coerce tells Pandas what to do when a value cannot be converted into a number.
num = numeric.isna().sum()
print(num)

affected_row = df.loc[numeric.isna(), ["customerID", "tenure", "TotalCharges"]] # it will print the data of affected rows only
print(affected_row)

filling_values_0 = numeric.fillna(0) #it will fill the NuN/blank value into 0
print(filling_values_0)

df['TotalCharges'] = filling_values_0 #it will update the data into original dataframe

print(df['TotalCharges'].isna().sum()) # verify the changes
print(df['TotalCharges'].dtype)

# 3.2: check unique value
print(df["gender"].unique()) #here we'll check unique value of all possible column
print(df["SeniorCitizen"].unique())
print(df["Partner"].unique())
print(df["Dependents"].unique())
print(df["PhoneService"].unique())
print(df["MultipleLines"].unique())
print(df["InternetService"].unique())
print(df["OnlineSecurity"].unique())
print(df["OnlineBackup"].unique())
print(df["DeviceProtection"].unique())
print(df["TechSupport"].unique())
print(df["StreamingTV"].unique())
print(df["StreamingMovies"].unique())
print(df["Contract"].unique())
print(df["PaperlessBilling"].unique())
print(df["PaymentMethod"].unique())
print(df["Churn"].unique())

print(df["customerID"].nunique()) #to check count of unique value
print(df["gender"].nunique())
print(df["Contract"].nunique())
print(df["PaymentMethod"].nunique())

#3.3: check duplicate value
print(df.duplicated("customerID").sum())

#3.4: Verify data types
print(df.dtypes)

# 3.5 Numerical values and outliers
print(df.describe()) #statical summary

Q1T = df['tenure'].quantile(0.25) #potential outliers
Q3T = df['tenure'].quantile(0.75)
IQRT = Q3T - Q1T
Lower_LimitT = Q1T - (1.5 * IQRT)
Upper_LimitT = Q3T + (1.5 * IQRT)
print(f"Tenure: \n Q1={Q1T} \n Q3={Q3T} \n IQR = {IQRT}")
print("Lower Limit =", Lower_LimitT) 
print("Upper Limit =", Upper_LimitT) 
print (((df["tenure"] < Lower_LimitT) | (df["tenure"] > Upper_LimitT)).sum())

Q1M = df['MonthlyCharges'].quantile(0.25)
Q3M = df['MonthlyCharges'].quantile(0.75)
IQRM = Q3M - Q1M
Lower_LimitM = Q1M - (1.5 * IQRM)
Upper_LimitM = Q3M + (1.5 * IQRM)
print(f"Monthly Charges: \n Q1={Q1M} \n Q3={Q3M} \n IQR = {IQRM}")
print("Lower Limit =", Lower_LimitM) 
print("Upper Limit =", Upper_LimitM) 
print (((df["MonthlyCharges"] < Lower_LimitM) | (df["MonthlyCharges"] > Upper_LimitM)).sum())

Q1C = df['TotalCharges'].quantile(0.25)
Q3C = df['TotalCharges'].quantile(0.75)
IQRC = Q3C - Q1C
Lower_LimitC = Q1C - (1.5 * IQRC)
Upper_LimitC = Q3C + (1.5 * IQRC)
print(f"TotalCharges \n Q1={Q1C} \n Q3={Q3C} \n IQR = {IQRC}")
print("Lower Limit =", Lower_LimitC) 
print("Upper Limit =", Upper_LimitC) 
print (((df["TotalCharges"] < Lower_LimitC) | (df["TotalCharges"] > Upper_LimitC)).sum())

# 3.6 – Final Data Quality Verification
print(df.shape) # to check the dataset still contains 7,043 rows and 21 columns
print(df.isna().sum()) #Check whether any columns contain missing values.print(df.isna().sum())
print(df.duplicated().sum()) #Check whether any complete rows are duplicated.
print(df["customerID"].nunique()) #Confirm every customer ID is unique.
print(df.dtypes) #Confirm all columns have appropriate data types

# Task 4.1 – Understand the Churn Distribution

# - How many customers have churned?
print(df[df["Churn"] == "Yes"].shape[0])

# - How many customers have not churned?
print(df[df["Churn"] == "No"].shape[0])

# - What percentage of customers have churned?
Churned_Customer = df[df["Churn"] == "Yes"].shape[0]
Total_Customer = df["Churn"].shape[0]
print((Churned_Customer/Total_Customer)*100)

# - Is the dataset balanced between churned and non-churned customers?
print(df.groupby('Churn').size())

# 4.2 – Churn Analysis by Contract Type

# Our three contract categories are:
# - Month-to-month
# - One year
# - Two year

#Which contract type has the highest number of customers?
print(df.groupby('Contract').size())

# how many customers churned under each contract type.
bool = df[df["Churn"] == "Yes"]
contract =  bool.groupby('Contract').size()
print(contract)

# Month-to-month contracts have the highest number of churned customers.
total_contract = df.groupby('Contract').size()
churn_rate = (contract / total_contract) * 100
print(churn_rate.round(2))

# 4.3 – Churn by Customer Tenure

# Find these five statistics:
# 1. Minimum tenure
# 2. Maximum tenure
# 3. Average tenure
# 4. Median tenure
# 5. Standard deviation

print(df['tenure'].min())
print(df['tenure'].max())
print(df['tenure'].mean())
print(df['tenure'].median())
print(df['tenure'].std())

# Create Tenure Groups

'''New customers	0–12 months
Early-stage	13–24    months
Mid-term	25–36 months
Long-term	37–48 months
Loyal customers	49–72 months'''

df['TenureGroup'] = pd.cut(
    df.tenure,
    bins=[0, 12, 24, 36, 48, 72], 
    labels=["New_customers", "Early_stage", "Mid-term", "Long-term", "Loyal Customers"],
    include_lowest=True
)

# to check that new column is created or not
print(df.columns)
print(df["TenureGroup"].count())
print(df["TenureGroup"].isna().sum())
print(df["TenureGroup"].value_counts())

# Now we want to find how many customers have churned in each tenure group.
# Your objective:
# 1. Filter customers where Churn = Yes.
# 2. Group those customers by TenureGroup.
# 3. Count the customers in each group

bool = df[df["Churn"] == "Yes"]
tenure_churn =  bool.groupby('TenureGroup').size()
print(tenure_churn)

total_customer = df.groupby('TenureGroup').size()
churn_rate = (tenure_churn / total_customer)* 100
print(churn_rate)

# 4.4 – Churn by Monthly Charges

# First task: Calculate the average & median monthly charges for:
# 1. Customers who churned (Churn = "Yes")
# 2. Customers who stayed (Churn = "No")
print(df.groupby('Churn')['MonthlyCharges'].mean())
print(df.groupby('Churn')['MonthlyCharges'].median())

# Create monthly charge groups.
# We'll divide customers into three categories:
# - Low charges
# - Medium charges
# - High charges

print(df['MonthlyCharges'].min())
print(df['MonthlyCharges'].max())

df["MonthlyCharges_group"] = pd.cut(
    df.MonthlyCharges,
    bins= [0, 40, 80, 120],
    labels= ["Low charges", "medium charges", "high charges"],
    include_lowest= True
)

print(df.columns)
print(df["MonthlyCharges_group"].value_counts())
print(df["MonthlyCharges_group"].isna().sum())


# Calculate churn by monthly charge group
# Now we want to find out how many customers churned in each group.
bool = df[df["Churn"] == "Yes"]
MonthlyChargeGroup = bool.groupby("MonthlyCharges_group").size()
print(MonthlyChargeGroup)

#Calculate the total number of customers in each MonthlyCharges_group using the original df (not the filtered bool DataFrame).
total_customer = df.groupby('MonthlyCharges_group').size()
print(total_customer)

print((MonthlyChargeGroup / total_customer) * 100)

#4.5 – Churn by Internet Service and Additional Services
total_customer = df.groupby('InternetService').size()
print(total_customer)
Churned_Customer = bool.groupby('InternetService').size()
print(Churned_Customer)
print((Churned_Customer / total_customer) * 100)

#additional services
# online security
total_customer = df.groupby('OnlineSecurity').size()
print(total_customer)
Churned_Customer = bool.groupby('OnlineSecurity').size()
print(Churned_Customer)

print((Churned_Customer / total_customer) * 100)

#online backup
total_customer = df.groupby('OnlineBackup').size()
print(total_customer)
Churned_Customer = bool.groupby('OnlineBackup').size()
print(Churned_Customer)

print((Churned_Customer / total_customer) * 100)

# DeviceProtection
total_customer = df.groupby('DeviceProtection').size()
print(total_customer)
Churned_Customer = bool.groupby('DeviceProtection').size()
print(Churned_Customer)

print((Churned_Customer / total_customer) * 100)

# TechSupport
total_customer = df.groupby('TechSupport').size()
print(total_customer)
Churned_Customer = bool.groupby('TechSupport').size()
print(Churned_Customer)

print((Churned_Customer / total_customer) * 100)

# StreamingTV
total_customer = df.groupby('StreamingTV').size()
print(total_customer)
Churned_Customer = bool.groupby('StreamingTV').size()
print(Churned_Customer)

print((Churned_Customer / total_customer) * 100)

# StreamingMovies
total_customer = df.groupby('StreamingMovies').size()
print(total_customer)
Churned_Customer = bool.groupby('StreamingMovies').size()
print(Churned_Customer)

print((Churned_Customer / total_customer) * 100)

# MultipleLines
total_customer = df.groupby('MultipleLines').size()
print(total_customer)
Churned_Customer = bool.groupby('MultipleLines').size()
print(Churned_Customer)

print((Churned_Customer / total_customer) * 100)

# PhoneService
total_customer = df.groupby('PhoneService').size()
print(total_customer)
Churned_Customer = bool.groupby('PhoneService').size()
print(Churned_Customer)

print((Churned_Customer / total_customer) * 100)

# 4.6 – Churn by Payment Method
total_customer = df.groupby('PaymentMethod').size()
print(total_customer)
Churned_Customer = bool.groupby('PaymentMethod').size()
print(Churned_Customer)

print((Churned_Customer / total_customer) * 100)

# 4.7 – Churn by Customer Demographics

# Gender
total_customer = df.groupby('gender').size()
print(total_customer)
Churned_Customer = bool.groupby('gender').size()
print(Churned_Customer)

print((Churned_Customer / total_customer) * 100)

# Senior Citizen
total_customer = df.groupby('SeniorCitizen').size()
print(total_customer)
Churned_Customer = bool.groupby('SeniorCitizen').size()
print(Churned_Customer)

print((Churned_Customer / total_customer) * 100)

# Partner
total_customer = df.groupby('Partner').size()
print(total_customer)
Churned_Customer = bool.groupby('Partner').size()
print(Churned_Customer)

print((Churned_Customer / total_customer) * 100)

# Dependents
total_customer = df.groupby('Dependents').size()
print(total_customer)
Churned_Customer = bool.groupby('Dependents').size()
print(Churned_Customer)

print((Churned_Customer / total_customer) * 100)

# 4.8 – Identify Key Churn Patterns and Business Insights

'''This is an important task. We'll bring together everything you've analysed and identify the strongest churn patterns.

We'll compare findings from:
- Contract type
- Customer tenure
- Monthly charges
- Internet and additional services
- Payment method
- Customer demographics'''

df.to_csv("Telco_Customer_Churn_Cleaned.csv", index=False) #it update all changes in the csv file