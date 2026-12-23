# Retail Sales Analytics
### End-to-End Business Intelligence Project using Alteryx, Snowflake & Power BI

## Project Overview

Retail Sales Analytics is an end-to-end data analytics project built using Alteryx, Snowflake and Microsoft Power BI.

The project transforms raw retail transaction data into a structured analytical data warehouse and interactive business intelligence dashboards. It focuses on understanding sales performance, customer behaviour, product performance and geographic revenue distribution.

## Business Objectives

- Analyze overall retail sales and revenue performance.
- Identify top-performing products and countries.
- Understand customer segmentation and purchasing behaviour.
- Analyze monthly, quarterly and weekday sales trends.
- Develop interactive dashboards to support business decision-making.

## Technology Stack

| Technology | Purpose |
|---|---|
| Alteryx Designer | Data ingestion, cleaning, transformation and validation |
| Snowflake | Cloud data warehouse, SQL transformations and analytics |
| Microsoft Power BI | Data modeling, DAX measures and interactive dashboards |
| SQL | Data querying, aggregation and analytical views |
| GitHub | Project version control and portfolio publishing |

## Dataset

**Source:** UCI Online Retail II Dataset

The dataset contains retail transactions from a UK-based online retailer across two periods:

- 2009–2010
- 2010–2011

Original dataset size: 1,067,371 transaction records.

Cleaned transaction dataset: 1,007,913 records.

## Project Architecture

1. **Data Ingestion:** Imported and combined the two source datasets using Alteryx.
2. **Data Cleaning:** Handled duplicate transactions, missing values, cancellations and invalid records.
3. **Data Transformation:** Created analytical fields, including revenue, sales year, month, quarter and weekday.
4. **Data Warehousing:** Loaded processed data into Snowflake using RAW, STAGING and ANALYTICS schemas.
5. **Data Modeling:** Developed a star schema with a central fact table and supporting dimension tables.
6. **Business Intelligence:** Connected Snowflake to Power BI and created interactive dashboards.

## Snowflake Data Model

The analytical model includes:

**Fact Table**
- FACT_SALES_POWERBI

**Dimension Tables**
- DIM_DATE
- DIM_COUNTRY
- DIM_CUSTOMER
- DIM_PRODUCT
- DIM_WEEKDAY

## Power BI Dashboards

The final report contains four interactive dashboard pages.

### 1. Executive Sales Overview
- Revenue and order KPIs
- Monthly revenue trends
- Country-wise revenue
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

## Key Project Metrics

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

## Repository Structure

```text
retail-sales-analytics/
│
├── alteryx/
├── snowflake_sql/
├── powerbi/
├── screenshots/
├── docs/
├── README.md
└── .gitignore
```

## Project Outcomes

- Developed a complete retail data preparation workflow.
- Built a cloud-based analytical data warehouse in Snowflake.
- Designed a star schema for business intelligence reporting.
- Created an interactive four-page Power BI dashboard.
- Developed business-focused KPIs and analytical insights.

## Author

**Shubhneet Tiwari**

Retail Sales Analytics | Data Analytics Portfolio Project

**Tools:** Alteryx | Snowflake | SQL | Microsoft Power BI

---

*This project was developed for data analytics learning, practical application and portfolio demonstration.*
