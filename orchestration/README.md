# Orchestration & Scheduling Strategy
This project is designed to run as an automated data pipeline in a production environment.
While this portfolio implementation is executed manually, the architecture is fully
orchestration-ready.
---
## Execution Flow
1. Data Ingestion
   - Python ingestion scripts load source CSV files into BigQuery RAW tables.
   - Scripts are idempotent and use overwrite logic to ensure consistent state.

   Order:
   - load_customers.py
   - load_products.py
   - load_stores.py
   - load_transactions.py

2. Transformations
   - SQL transformations create dimension and fact tables in the ANALYTICS dataset.
   - Dependencies:
     - Dimension tables run after RAW ingestion
     - Fact table runs after all dimensions are created

3. Data Quality Checks
   - Row count validation between RAW and ANALYTICS
   - Primary key null checks
   - Duplicate key detection
   - Referential integrity checks between fact and dimension tables

4. Business Consumption
   - Optimized analytics tables are consumed by Power BI using DirectQuery / Import mode
   - Measures and KPIs are defined in the semantic layer

---

## Scheduling Strategy (Production)

In a real production setup, this pipeline would be orchestrated using one of the following:

- Apache Airflow (Cloud Composer)
- Cloud Scheduler + Cloud Run
- Cron-based execution (for simple workloads)

Recommended schedule:
- Daily ingestion and transformation at off-peak hours
- Incremental ingestion for transaction data if data volume increases

---

## Failure Handling & Monitoring

- Each task is independently executable and idempotent
- Downstream tasks depend on upstream success
- Failures are logged at task level
- Data quality checks act as guardrails before analytics consumption

---

## Why Orchestration Was Not Implemented Directly

This project focuses on demonstrating:
- Correct data modeling
- Scalable transformation design
- Production-ready thinking

Orchestration is intentionally documented rather than deployed to keep the project
lightweight, portable, and interview-focused.
