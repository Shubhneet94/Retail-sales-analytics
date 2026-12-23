select
    current_account() as account_name,
    current_user() as user_name,
    current_role() as current_role,
    current_warehouse() as current_warehouse,
    current_database() as current_database,
    current_schema() as current_schema;

-- creating database

    create database if not exists retail_analytics;

    use retail_analytics;

    show databases like 'retail_analytics';

   -- creating schema 
   
    create schema if not exists raw;

    create schema if not exists staging ;

    create schema if not exists analytics;

    show schemas in database retail_analytics;


-- creating warehouse

create warehouse if not exists retail_wh
with
    warehouse_size='xsmall'
    auto_suspend= 60
    auto_resume = true;

use warehouse retail_wh;

show warehouses like 'retail_wh';

-- creating table

CREATE TABLE IF NOT EXISTS ONLINE_RETAIL (
    INVOICE VARCHAR(30),
    STOCKCODE VARCHAR(30),
    DESCRIPTION VARCHAR(500),
    QUANTITY FLOAT,
    INVOICE_DATE TIMESTAMP_NTZ,
    PRICE FLOAT,
    CUSTOMER_ID VARCHAR(30),
    COUNTRY VARCHAR(100),
    REVENUE FLOAT,
    SALES_YEAR INTEGER,
    SALES_MONTH VARCHAR(10),
    MONTH_NAME VARCHAR(20),
    SALES_QUARTER VARCHAR(10),
    DAY_NAME VARCHAR(20)
);

desc table online_retail;


use database retail_analytics;
use schema raw;
use warehouse retail_wh;

-- counting number of rows of table

select 
    count(*) as total_records
from online_retail;

--Inspecting loaded data 

select * from online_retail
limit 10;


-- checking missing values and invalid records

select 
    count(*) as total_records,
    count_if(Invoice IS NULL) as Null_Invoices,
    count_if(stockcode is null) as Null_Stockcodes,
    count_if(invoice_date is null) as NUll_Dates,
    count_if(revenue is null) as NUll_revenue,
    count_if(customer_id is null) as Missing_Customer_IDs,
    count_if(Quantity <=0) as Invalid_Quantity,
    count_if(Price <=0) as Invalid_Price,
    count_if(Revenue = 0) as Invalid_Revenue,
from online_retail;

-- Investigating Records 

select 
    invoice, 
    stockcode,
    description,
    quantity,
    invoice_date,
    price,
    revenue,
    country
from online_retail
where price<=0
order by price;

SELECT
    COUNT_IF(PRICE IS NULL) AS NULL_PRICE,
    COUNT_IF(PRICE = 0) AS ZERO_PRICE,
    COUNT_IF(PRICE < 0) AS NEGATIVE_PRICE
FROM RETAIL_ANALYTICS.RAW.ONLINE_RETAIL;

--checking the original alteryx data

SELECT
    COUNT(*) AS TOTAL,
    COUNT_IF(PRICE = 0) AS ZERO_PRICE,
    COUNT_IF(PRICE < 0) AS NEGATIVE_PRICE,
    MIN(PRICE) AS MIN_PRICE,
    MAX(PRICE) AS MAX_PRICE
FROM RETAIL_ANALYTICS.RAW.ONLINE_RETAIL;

SELECT
    INVOICE,
    STOCKCODE,
    QUANTITY,
    PRICE,
    REVENUE
FROM RETAIL_ANALYTICS.RAW.ONLINE_RETAIL
WHERE PRICE = 0
ORDER BY INVOICE;

-- checking revenue precision

SELECT
    INVOICE,
    STOCKCODE,
    QUANTITY,
    PRICE,
    REVENUE,
    QUANTITY * PRICE AS EXPECTED_REVENUE,
    REVENUE - (QUANTITY * PRICE) AS REVENUE_DIFFERENCE
FROM RETAIL_ANALYTICS.RAW.ONLINE_RETAIL
WHERE PRICE = 0;

SELECT
    COUNT_IF(REVENUE != QUANTITY * PRICE) AS MISMATCHED_RECORDS
FROM RETAIL_ANALYTICS.RAW.ONLINE_RETAIL;

-- check mismatches using a tolerance

SELECT
    COUNT(*) AS TOTAL_RECORDS,

    COUNT_IF(
        ABS(REVENUE - (QUANTITY * PRICE)) > 0.000001
    ) AS SIGNIFICANT_MISMATCHES,

    COUNT_IF(
        ABS(REVENUE - (QUANTITY * PRICE)) <= 0.000001
    ) AS MATCHING_RECORDS

FROM RETAIL_ANALYTICS.RAW.ONLINE_RETAIL;


-- Investigate the 18 zero_price records

SELECT
    INVOICE,
    STOCKCODE,
    QUANTITY,
    PRICE::VARCHAR AS PRICE_STORED,
    REVENUE::VARCHAR AS REVENUE_STORED,
    (QUANTITY * PRICE)::VARCHAR AS CALCULATED_REVENUE
FROM RETAIL_ANALYTICS.RAW.ONLINE_RETAIL
WHERE PRICE = 0;

-- verifying 18 records before correction 

SELECT
    INVOICE,
    STOCKCODE,
    QUANTITY,
    PRICE,
    REVENUE
FROM RETAIL_ANALYTICS.RAW.ONLINE_RETAIL
WHERE INVOICE IN (
    '494914', '496222', '496473', '496643',
    '497935', '498562', '499056', '499399',
    '501176', '504332', '506303', '522766',
    '531433', '533528', '550193', '561226',
    '568200', '568375'
)
ORDER BY INVOICE;

-- isolate the 18 affected records

SELECT
    INVOICE,
    STOCKCODE,
    QUANTITY,
    PRICE,
    REVENUE
FROM RETAIL_ANALYTICS.RAW.ONLINE_RETAIL
WHERE PRICE = 0
  AND REVENUE = 0.001
ORDER BY INVOICE;


-- correct the price precision

UPDATE RETAIL_ANALYTICS.RAW.ONLINE_RETAIL
SET PRICE = 0.001
WHERE PRICE = 0
  AND REVENUE = 0.001
  AND QUANTITY = 1
  AND STOCKCODE IN ('PADS', 'BANK CHARGES');

  SELECT
    COUNT(*) AS TOTAL_CORRECTED_RECORDS,
    COUNT_IF(PRICE = 0.001) AS PRICE_RESTORED
FROM RETAIL_ANALYTICS.RAW.ONLINE_RETAIL
WHERE REVENUE = 0.001;

-- Inspecting the 18 updated records

SELECT
    INVOICE,
    STOCKCODE,
    QUANTITY,
    PRICE,
    REVENUE,
    ROUND(PRICE, 6) AS PRICE_ROUNDED,
    ROUND(REVENUE, 6) AS REVENUE_ROUNDED
FROM RETAIL_ANALYTICS.RAW.ONLINE_RETAIL
WHERE STOCKCODE IN ('PADS', 'BANK CHARGES')
  AND ROUND(REVENUE, 3) = 0.001
ORDER BY INVOICE;

DESC TABLE RETAIL_ANALYTICS.RAW.ONLINE_RETAIL;

ALTER TABLE RETAIL_ANALYTICS.RAW.ONLINE_RETAIL
ALTER COLUMN PRICE SET DATA TYPE NUMBER(38,6);

ALTER TABLE RETAIL_ANALYTICS.RAW.ONLINE_RETAIL
ADD COLUMN PRICE_NEW NUMBER(38,6);

UPDATE RETAIL_ANALYTICS.RAW.ONLINE_RETAIL
SET PRICE_NEW = PRICE;

SELECT
    COUNT(*) AS TOTAL_RECORDS,
    COUNT(PRICE_NEW) AS COPIED_PRICE_RECORDS,
    MIN(PRICE_NEW) AS MIN_PRICE,
    MAX(PRICE_NEW) AS MAX_PRICE
FROM RETAIL_ANALYTICS.RAW.ONLINE_RETAIL;


-- Restore the 18 affected prices

UPDATE RETAIL_ANALYTICS.RAW.ONLINE_RETAIL
SET PRICE_NEW = 0.001
WHERE PRICE_NEW = 0
  AND REVENUE = 0.001
  AND QUANTITY = 1
  AND STOCKCODE IN ('PADS', 'BANK CHARGES');

  SELECT
    COUNT(*) AS TOTAL_CORSTED_RECORDS,
    COUNT_IF(PRICE_NEW = 0.001) AS RESTORED_PRICES
FROM RETAIL_ANALYTICS.RAW.ONLINE_RETAIL
WHERE REVENUE = 0.001;

-- Replace the original PRICE column

ALTER TABLE RETAIL_ANALYTICS.RAW.ONLINE_RETAIL
DROP COLUMN PRICE;

-- Rename PRICE_NEW to PRICE

ALTER TABLE RETAIL_ANALYTICS.RAW.ONLINE_RETAIL
RENAME COLUMN PRICE_NEW TO PRICE;

-- Verify the new column definition

DESC TABLE RETAIL_ANALYTICS.RAW.ONLINE_RETAIL;


-- Final validation 

SELECT
    COUNT(*) AS TOTAL_RECORDS,

    COUNT_IF(INVOICE IS NULL) AS NULL_INVOICES,
    COUNT_IF(STOCKCODE IS NULL) AS NULL_STOCKCODES,
    COUNT_IF(INVOICE_DATE IS NULL) AS NULL_DATES,
    COUNT_IF(REVENUE IS NULL) AS NULL_REVENUE,

    COUNT_IF(PRICE <= 0) AS INVALID_PRICE,
    COUNT_IF(QUANTITY <= 0) AS INVALID_QUANTITY,
    COUNT_IF(REVENUE <= 0) AS INVALID_REVENUE,

    COUNT_IF(CUSTOMER_ID IS NULL) AS MISSING_CUSTOMER_IDS,

    COUNT_IF(
        ABS(REVENUE - (QUANTITY * PRICE)) > 0.000001
    ) AS SIGNIFICANT_REVENUE_MISMATCHES

FROM RETAIL_ANALYTICS.RAW.ONLINE_RETAIL;

