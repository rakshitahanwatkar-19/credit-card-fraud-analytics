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

```

## Workflow
1. Data Cleaning & Feature Engineering (Python)

* Removed 1,081 duplicate rows and verified zero missing values using pandas and NumPy.

* Engineered new analytical features:

* Transaction_ID (unique row identifier)

* Hour (transaction hour derived from Time, 0–23)

* Day (Day 1 vs. Day 2 split at 86,400 seconds)

* Amount_Tier (Micro(<$10), Small($10-$100), Medium ($100-$500), High(>$500))

* Risk_Zone (High Anomaly Zone (V14 <-5) vs. Normal Zone)

2. Exploratory Analysis (MySQL)

* Loaded the cleaned dataset into fraud_project_db and ran SQL queries to analyze transaction averages, hourly fraud spikes, spending-tier risk, and anomalous/card-testing cases.

3. Interactive Dashboard (Power BI)

* Connected Power BI to MySQL and created custom DAX measures (Total Transactions, Fraud Count, Legitimate Count, Fraud Rate %, Total Amount, Fraud Amount, Avg Transaction Amount).

* Built KPI cards, a dual-axis hourly transaction volume vs. fraud rate chart, an Amount_Tier risk bar chart, a fraud-only drill-down table, and interactive slicers (Status, Amount_Tier, Day).

# Dataset
* Source: Credit Card Fraud Detection Dataset (Kaggle)

* Note: The raw creditcard.csv file is excluded from this repository due to GitHub file size limits.

# How to Run Locally
1. Download creditcard.csv from Kaggle.

2. Open notebooks/step1_eda_cleaning.ipynb, update the local input/output CSV file paths to match your machine, and run all cells to generate cleaned_creditcard.csv.

3. Import cleaned_creditcard.csv into MySQL (fraud_project_db) and run the queries in sql/.

4. Open powerbi/Credit_Card_Fraud_Dashboard.pbix in Power BI Desktop and refresh the data source connection.

# Tools & Technologies
* Python: pandas, NumPy, Jupyter Notebook

* Database: MySQL / MySQL Workbench

* BI & Visualization: Power BI Desktop, DAX

## Author
**Rakshita Hanwatkar**

LinkedIn: [linkedin.com/in/rakshitahanwatkar](https://www.linkedin.com/in/rakshitahanwatkar)
