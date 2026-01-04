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
│ └── (planned)
│
├── orchestration/
│ └── (planned)
│
├── powerbi/
│ └── (planned)
│
└── README.md


---

## Technologies Used

- Google Cloud Platform (GCP)
- BigQuery
- Python
- Pandas
- VS Code
- Git & GitHub (planned)
- Power BI (planned)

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

## Phase 2 – Data Ingestion (Completed)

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

## Current Status

✔ Raw data ingestion completed successfully  
✔ All tables available in BigQuery  
✔ Project ready for transformation layer  

---

## Next Planned Phases

- Phase 3: Data Transformations (BigQuery SQL)
- Phase 4: Analytics Data Model
- Phase 5: Orchestration (Airflow / Composer)
- Phase 6: Data Quality Checks
- Phase 7: Reporting with Power BI
- Phase 8: Production Hardening & Documentation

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

