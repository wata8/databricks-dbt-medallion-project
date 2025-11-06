# ✈️ Data Engineering Project: Databricks + dbt Core (Medallion Architecture)

This project demonstrates an end-to-end **Data Engineering Pipeline** using Databricks and dbt Core with the **Medallion Architecture (Bronze → Silver → Gold)** pattern.

## 🧠 Tools Used
- Databricks Free Edition
- dbt Core (CLI)
- Delta Lake (Delta Tables)
- PySpark
- SQL

## ⚙️ Architecture
- **Bronze Layer:** Raw data ingestion into Delta tables  
- **Silver Layer:** Cleaned and standardized data  
- **Gold Layer:** Aggregated business-level tables using dbt models

## 🧩 Key Features
- Delta table transformations and versioning  
- dbt macros for schema control (`generate_schema_name`)  
- Data aggregation in Gold layer  
- Modular SQL transformations  

## 📚 How to Run
1. Clone this repo
2. Configure `profiles.yml` with your Databricks token, catalog, and schema
3. Run:
   ```bash
   dbt debug
   dbt run

