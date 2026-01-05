# Retail Data Platform (GCP)

## Project Overview
This project demonstrates an end-to-end **Retail Data Platform** built on **Google Cloud Platform (GCP)**.  

It covers data ingestion, storage, transformation, and analytics, following real-world **Data engineering best practices**.

The goal of this project is to simulate how raw retail data flows from source files into a cloud data warehouse and becomes analytics-ready.

---

## Architecture Overview

Source CSV Files  
→ Python Ingestion Scripts  
→ Google BigQuery (Raw Layer)  
→ Transformations (Planned)  
→ Analytics & Reporting (Planned)

---

## Project Structure
retail-data-platform/
│
├── data/
│ └── raw/
│ ├── customers.csv
│ ├── products.csv
│ ├── stores.csv
│ └── transactions.csv
│
├── ingestion/
│ ├── keys/
│ │ └── retail-ingestion-sa.json
│ ├── load_customers.py
│ ├── load_products.py
│ ├── load_stores.py
│ └── load_transactions.py
│
├── transformations/
│ 
│
├── orchestration/
│ └── Readme.md
│
├── powerbi/
│ └── Readme.md
│
└── README.md


---

## Technologies Used

- Google Cloud Platform (GCP)
- BigQuery
- Python
- Pandas
- VS Code
- Git & GitHub 
- Power BI 

---

## Phase 1 – Raw Data Preparation

- Designed raw data layer
- Created CSV files for:
  - Customers
  - Products
  - Stores
  - Transactions
- Performed basic data validation:
  - Schema checks
  - Null value checks
  - Primary key validation

---

## Phase 2 – Data Ingestion 

- Created GCP Project
- Created BigQuery dataset: `raw`
- Created Service Account for ingestion
- Configured authentication using `GOOGLE_APPLICATION_CREDENTIALS`
- Built Python ingestion scripts using BigQuery Client API
- Loaded all raw CSV files into BigQuery tables:
  - `raw.customers`
  - `raw.products`
  - `raw.stores`
  - `raw.transactions`
- Implemented `WRITE_TRUNCATE` for idempotent loads

---

## How to Run Ingestion

1. Set environment variable:
GOOGLE_APPLICATION_CREDENTIALS=path/to/retail-ingestion-sa.json

2. Install dependencies:
python -m pip install pandas google-cloud-bigquery

3. Run ingestion scripts:
python ingestion/load_customers.py
python ingestion/load_products.py
python ingestion/load_stores.py
python ingestion/load_transactions.py


---

## Key Learnings

- Secure authentication using service accounts
- Building idempotent ingestion pipelines
- Structuring a production-grade data engineering project
- Working with BigQuery via Python APIs

---

## Future Enhancements

- Add data quality checks
- Add partitioning and clustering
- Implement orchestration
- Add CI/CD

## Phase 3 – Business / Semantic Layer
- Built business-focused aggregate tables
- Designed KPIs for revenue, transactions, and performance
- Optimized analytics tables for BI and reporting tools

### Phase 4 – Data Quality & Integrity
- Row count validation between raw and analytics layers
- Primary key null checks
- Duplicate key checks
- Referential integrity checks for fact and dimension tables

### Phase 5
- Implemented date partitioning and clustering on fact table
- Optimized BigQuery storage for BI query performance

## Power BI – Reporting & Visualization

The analytics layer is consumed using Microsoft Power BI to deliver
business insights through interactive dashboards.

Key highlights:
- Star schema semantic model built on BigQuery analytics tables
- Centralized DAX measures for KPIs
- Interactive visuals including KPI cards, trend analysis, and store-level breakdowns
- Date slicers and cross-filtering for exploratory analysis

The Power BI layer demonstrates how curated warehouse data can be
translated into decision-ready insights for business users.

For detailed documentation, refer to:
`powerbi/README.md`

## Orchestration

The project follows a script-based orchestration approach to manage
end-to-end pipeline execution.

- Ingestion, transformation, and data quality steps are executed in a
  controlled sequence.
- Dependencies between layers (raw → dimensions → fact → business)
  are explicitly maintained.
- The pipeline design is orchestration-ready and can be extended to
  Apache Airflow / Cloud Composer.

Detailed orchestration design and execution flow are documented in:
`orchestration/README.md`


