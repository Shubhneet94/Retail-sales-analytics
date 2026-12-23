# Retail Sales Analytics
### End-to-End Business Intelligence Project | Alteryx • Snowflake • Power BI

## Project Overview

This project demonstrates an end-to-end retail data analytics solution, transforming over one million raw retail transaction records into a structured analytical data warehouse and interactive business intelligence dashboards.

Using Alteryx, Snowflake, SQL and Microsoft Power BI, the project explores sales performance, customer behaviour, product performance and geographic revenue distribution to generate meaningful business insights.

## Business Objectives

- Analyze overall sales performance and revenue trends.
- Identify top-performing products and countries.
- Understand customer purchasing behaviour and segmentation.
- Evaluate monthly, quarterly and weekday sales patterns.
- Build interactive dashboards to support data-driven business decisions.

## Technology Stack

| Technology | Application |
|---|---|
| Alteryx Designer | Data ingestion, cleaning, transformation and validation |
| Snowflake | Cloud data warehousing and analytical data modeling |
| SQL | Data querying, transformations, aggregations and analytical views |
| Microsoft Power BI | Data modeling, DAX measures and interactive dashboards |
| GitHub | Version control and project documentation |

## Dataset

**Source:** [UCI Online Retail II Dataset](https://archive.ics.uci.edu/dataset/502/online+retail+ii)

The dataset contains historical transactions from a UK-based online retailer across two periods:

- 2009–2010
- 2010–2011

| Description | Records |
|---|---:|
| Original raw transactions | 1,067,371 |
| Cleaned transactions | 1,007,913 |

Data preparation included duplicate handling, missing-value assessment, cancellation identification, invalid-record handling and revenue calculation.

*Note: The full dataset is not included in this repository because of its size.*

## Project Workflow & Architecture


## Project Architecture

```mermaid
flowchart TD
    A["UCI Online Retail II Dataset<br/>1,067,371 Raw Records"]
    B["Alteryx Designer<br/>Data Cleaning & Transformation"]
    C["Processed Dataset<br/>1,007,913 Clean Records"]
    D["Snowflake Data Warehouse<br/>RAW → STAGING → ANALYTICS"]
    E["Star Schema<br/>1 Fact Table + 5 Dimension Tables"]
    F["SQL Analytics & Business Views"]
    G["Microsoft Power BI<br/>Data Modeling & DAX"]
    H["Executive Sales Overview"]
    I["Customer Analytics"]
    J["Sales Deep Dive"]
    K["Product & Geographic Insights"]

    A --> B
    B --> C
    C --> D
    D --> E
    E --> F
    F --> G
    G --> H
    G --> I
    G --> J
    G --> K
```


The project follows an end-to-end analytics workflow:

1. **Data Ingestion:** Imported and combined the two source datasets using Alteryx.
2. **Data Cleaning:** Identified and handled duplicates, missing values, cancellations and invalid records.
3. **Data Transformation:** Created calculated fields including revenue, sales year, month, quarter and weekday.
4. **Data Warehousing:** Loaded the processed data into Snowflake using RAW, STAGING and ANALYTICS schemas.
5. **Data Modeling:** Designed a star schema with a central fact table and five dimension tables.
6. **Business Intelligence:** Connected Snowflake to Power BI and developed four interactive dashboard pages.

## Snowflake Data Model

The analytical model consists of:

**Fact Table**
- `FACT_SALES_POWERBI`

**Dimension Tables**
- `DIM_DATE`
- `DIM_COUNTRY`
- `DIM_CUSTOMER`
- `DIM_PRODUCT`
- `DIM_WEEKDAY`

The star schema supports analytical reporting across time, geography, customers, products and weekdays.

## Power BI Dashboard

The final Power BI report contains four interactive pages.

### 1. Executive Sales Overview
- Revenue and order KPIs
- Monthly revenue trends
- Country-wise revenue performance
- Top-performing products
- Customer segmentation

### 2. Customer Analytics
- Customer revenue analysis
- Top 10 customers
- Customer segmentation
- Purchase behaviour
- Customer performance details

### 3. Sales Deep Dive
- Monthly revenue trends
- Monthly order trends
- Quarterly sales performance
- Weekday sales analysis
- Monthly quantity sold

### 4. Product & Geographic Insights
- Top 10 products by revenue
- Top 10 products by quantity sold
- Country revenue performance
- Country revenue distribution
- Product performance details


## Power BI Dashboard Previews

### 1. Executive Sales Overview

![Executive Sales Overview](7_Screenshot/1.%20Executive%20Sales%20Overview.png)

### 2. Customer Analytics

![Customer Analytics](7_Screenshot/2.%20Customer%20Analytics.png)

### 3. Sales Deep Dive

![Sales Deep Dive](7_Screenshot/3.%20Sales%20Deep%20Dive.png)

### 4. Product & Geographic Insights

![Product & Geographic Insights](7_Screenshot/4.%20Product%20%26%20Geographic%20Insights.png)


## Key Project Metrics

## Key Business Insights

### 1. Geographic Sales Performance
- The United Kingdom was the dominant revenue-generating market, contributing approximately £17.41 million.
- UK revenue represented approximately 85% of total project revenue.
- Ireland, Netherlands, Germany and France were among the other leading markets.

### 2. Product Performance
- The product with StockCode `M` (Manual) generated approximately £339,226 in revenue.
- `REGENCY CAKESTAND 3 TIER` was another leading product, generating approximately £330,590.
- Product-level analysis helps identify high-revenue products and opportunities for inventory planning.

### 3. Monthly Sales Trends
- November 2011 was the highest-revenue month, generating approximately £1.50 million.
- Monthly trend analysis helps identify seasonal patterns and changes in sales performance.

### 4. Weekday Sales Performance
- Thursday recorded the highest revenue among weekdays, at approximately £4.20 million.
- Weekday analysis can support sales planning and operational resource allocation.

### 5. Customer Analytics
- The cleaned dataset contains 5,878 identifiable customers.
- Customer segmentation and purchasing behaviour were analyzed using customer-level attributes.
- Customer-level findings should be interpreted using records with available customer IDs, as some transactions have missing customer information.

### Business Value

These findings demonstrate how raw retail transaction data can be transformed into actionable insights for revenue monitoring, product performance evaluation, geographic analysis, customer understanding and business planning.


| Metric | Result |
|---|---:|
| Raw Transactions | 1,067,371 |
| Clean Transactions | 1,007,913 |
| Total Invoices | 40,077 |
| Unique Customers | 5,878 |
| Countries | 43 |
| Unique Stock Codes | 4,916 |
| Total Revenue | £20.48 Million |
| Total Quantity Sold | 11.21 Million |

*Metrics are based on the completed project analysis.*

## Repository Structure

```text
Retail-sales-analytics/
│
├── 2_Alteryx/
│
├── 3_Snowflake_Sql/
│   └── SQL_Scripts/
│
├── 5_Power_BI/
│
├── 7_Screenshot/
│
├── .gitignore
└── README.md
```

## Project Outcomes

- Developed an end-to-end retail data preparation and ETL workflow using Alteryx.
- Processed and validated more than one million transaction records.
- Built a cloud-based analytical data warehouse in Snowflake.
- Designed a star schema with one fact table and five dimension tables.
- Created analytical SQL queries and business-focused views.
- Developed a four-page interactive Power BI dashboard.
- Analyzed sales, customer, product and geographic performance.

## Skills Demonstrated

**Data Preparation:** Data cleaning, ETL, data profiling, validation and transformation.

**Data Warehousing:** Snowflake, schemas, fact and dimension tables, star schema modeling.

**SQL:** Joins, aggregations, analytical queries, views and data validation.

**Business Intelligence:** Power BI, data modeling, DAX measures, KPI development, interactive dashboards and business analysis.

**Portfolio Management:** Git, GitHub and technical documentation.

## Author

**Shubhneet Tiwari**

Data Analytics Portfolio Project

Technologies: Alteryx | Snowflake | SQL | Microsoft Power BI

---

This project was developed as a practical demonstration of end-to-end data analytics, business intelligence and data-driven decision-making.
