# 📊 Google Ads ETL Pipeline

A complete end-to-end **ETL pipeline** that ingests raw Google Ads data, transforms it using Python/Pandas, and loads the final analytics dataset into CSV/MySQL. This project follows real-world data engineering patterns such as raw → staged → analytics layers, modular ETL scripts, and SQL integration.


## 🚀 Project Overview

This ETL pipeline performs:

### **1. Extract**
- Reads raw Google Ads CSV data from `data/raw/`
- Performs basic validation
- Moves cleaned files to `data/staged/`

### **2. Transform**
- Parses dates
- Cleans and filters invalid rows  
  (e.g., rows with both impressions = 0 and clicks = 0)
- Aggregates metrics
- Generates analytics-ready dataset

### **3. Load**
- Outputs final transformed data to:
  - `data/analytics/ads_analytics.csv`
  - Loads into MySQL tables using SQL scripts

---

## 📁 Project Structure

- `data/`
  - `raw/` — source raw CSVs (e.g., `google_ads.csv`)
  - `staged/` — intermediate staged files produced by the Python ETL 
  - `analytics/` — analytics-ready outputs
- `sql/` — DDL / load SQL (e.g., `ddl.sql`, `data_load.sql` , `daily_load.sql`)
- `src/`
  - `python_etl/` — simple pandas-based ETL scripts
    - `ingest.py` — reads CSV from `data/raw`, normalizes headers, writes to `data/staged`
    - `transform.py` — transformation logic (apply cleaning, column mapping)


## Requirements

- Python 3.8+ (3.10+ recommended)
- pip

Optional: Java and PySpark if you run the PySpark jobs.

It's a good idea to create a virtual environment for development:

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install --upgrade pip
```

If you want reproducible installs, create a `requirements.txt` with the packages you need, for example:

```text
pandas
pyarrow
pyspark  # only if needed
mysql-connector-python  # if loading to MySQL via Python
pytest
```

Then install:

```bash
pip install -r requirements.txt
```


## Running the Python ETL

The small ingestion script reads from `data/raw` and writes normalized CSVs to `data/staged`.

Default invocation (from project root):

```bash
python3 src/python_etl/ingest.py
```

This script expects a file `data/raw/google_ads.csv` by default. If you want more robustness, run `ingest.py` after editing it to accept a filename or provide the CSV in `data/raw`.

After ingest, staged files will be at `data/staged/google_ads.csv`.

To run your transformation step (if present):

```bash
python3 src/python_etl/transform.py
```

(See `transform.py` for usage details — it may accept parameters or expect the staged file.)

## Importing data into MySQL

```bash
mysql --defaults-file=my.cnf "google_ads" < "data_load.sql"
```

```bash
mysql --defaults-file=my.cnf "google_ads" < "daily_load.sql"
```
