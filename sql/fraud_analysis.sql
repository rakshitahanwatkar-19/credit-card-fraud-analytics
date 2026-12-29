create database creditcard_fraud_db;
use creditcard_fraud_db;



CREATE TABLE creditcard (
    Time DOUBLE,
    V1 DOUBLE, V2 DOUBLE, V3 DOUBLE, V4 DOUBLE, V5 DOUBLE,
    V6 DOUBLE, V7 DOUBLE, V8 DOUBLE, V9 DOUBLE, V10 DOUBLE,
    V11 DOUBLE, V12 DOUBLE, V13 DOUBLE, V14 DOUBLE, V15 DOUBLE,
    V16 DOUBLE, V17 DOUBLE, V18 DOUBLE, V19 DOUBLE, V20 DOUBLE,
    V21 DOUBLE, V22 DOUBLE, V23 DOUBLE, V24 DOUBLE, V25 DOUBLE,
    V26 DOUBLE, V27 DOUBLE, V28 DOUBLE,
    Amount DOUBLE,
    Class INT,
    Transaction_ID INT PRIMARY KEY,
    Hour INT,
    Day VARCHAR(10),
    Amount_Tier VARCHAR(25),
    Risk_Zone VARCHAR(40)
);

SET GLOBAL local_infile = 1;

LOAD DATA LOCAL INFILE 'C:\\Users\\SHREE\\Desktop\\credit_card_fraud_project\\cleaned_creditcard.csv'
INTO TABLE creditcard
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;



-- Count total transactions.
select count(*)  as total_transactions
from creditcard_fraud_db.creditcard;


-- Calculate total transaction amount.
select sum(Amount) as total_amount
from creditcard_fraud_db.creditcard;

-- Find fraudulent transactions.
select Transaction_ID,Day,Hour,Amount,Amount_Tier,Risk_Zone,Class
from creditcard
where Class=1
order by Amount desc




--  Calculate fraud percentage.
select count(*) as total_transactions,
sum(Class) as fraud_count,
round((sum(Class)* 100.0)/count(*),4) as fraud_percentage
from creditcard;


--  Find customers with the highest transaction value.

select Transaction_ID,Day,Hour,Amount,Amount_Tier,
case when Class=1 then 'Fraud' else 'Legitimate' end as status
from creditcard 
order by Amount desc
limit 10;

--  Analyze transactions by merchant category.
select Amount_Tier as transaction_category,
count(*) as total_transactions,
sum(Class) as fraud_count,
round(sum(Class) *100/count(*),4) as fraud_rate_pct,
round(sum(Amount),2) as total_amount,
round(sum(case when Class=1 then Amount else 0 end),2) as fraud_amount
from creditcard 
group by Amount_Tier
Order by total_amount desc; 

--  Find hourly transaction trends.
select Hour,
count(*) as total_transactions,
sum(Class) as fraud_count,
round(sum(Amount),2) as total_amount,
round(avg(Amount),2) as avg_amount,
round(sum(Class)*100/count(*),4) as fraud_rate_pct
from creditcard
group by Hour
order by Hour asc;

--  Rank customers by transaction amount.
select rank() over (order by Amount desc) as amount_rank,
Transaction_ID,
Amount,
Amount_Tier,
case when Class=1 then 'Fraud' else 'Legitimate' end as status
from creditcard
limit 15;

--  Calculate average transaction amount.
select count(*) as total_transactions,
round(avg(Amount),2) as avg_transaction_amt
from creditcard

--  Identify suspicious transaction locations.
SELECT 
    Risk_Zone,
    COUNT(*) AS total_transactions,
    SUM(Class) AS fraud_count,
    ROUND(SUM(Class) * 100.0 / COUNT(*), 4) AS fraud_rate_pct,
    ROUND(SUM(CASE WHEN Class = 1 THEN Amount ELSE 0 END), 2) AS total_fraud_amount
FROM creditcard
GROUP BY Risk_Zone
ORDER BY fraud_rate_pct DESC;
 
