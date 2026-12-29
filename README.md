# Credit Card Fraud Detection Analytics

An end-to-end data analytics project built with **Python (pandas, NumPy)**, **MySQL**, and **Power BI** to clean, explore, and visualize credit card fraud patterns across 283,726 transactions.

![Dashboard Preview](powerbi/dashboard.png)

## Key Metrics
* **Total Transactions:** 283,726 (after removing 1,081 duplicates)
* **Fraudulent Transactions:** 473
* **Legitimate Transactions:** 283,253
* **Fraud Rate:** 0.1667%
* **Total Transaction Volume:** $25,102,001.68

## Project Structure
```text
credit-card-fraud-analytics/
├── notebooks/
│   └── step1_eda_cleaning.ipynb      # Data cleaning & feature engineering in Python
├── sql/
│   └── fraud_analysis.sql            # Exploratory SQL queries on fraud_project_db
├── powerbi/
│   ├── Credit_Card_Fraud_Dashboard.pbix
│   └── dashboard.png                 # Dashboard preview screenshot
└── README.md
