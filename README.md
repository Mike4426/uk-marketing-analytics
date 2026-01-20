# UK Marketing Performance & Customer Behaviour Analytics

## Project Overview

This project analyses UK e-commerce marketing performance using
transaction-level data to evaluate long-term customer value by acquisition channel.

The analysis goes beyond standard analytics dashboards by combining:
- customer acquisition data
- order-level transaction history
- marketing spend by channel

The goal is to support data-driven budget allocation decisions based on
LTV, CAC, retention, and cohort behaviour.

A concise, non-technical overview of findings is available here:
**[Executive Summary](EXECUTIVE_SUMMARY.md)**

---

## Business Questions
- Which marketing channels drive the highest long-term customer value?
- How does acquisition cost compare to customer lifetime value across channels?
- Where is marketing budget being inefficiently allocated?
- Which channels should be scaled, optimised, or deprioritised?

---

## Dataset
- Source: UCI Online Retail Dataset (https://archive.ics.uci.edu/dataset/352/online+retail)
- Scope: UK market only (~91% of transactions)
- Time period: December 2010 - December 2011
- Granularity: transaction-level order data

Due to data limitations, acquisition channels and marketing spend are modelled to simulate realistic first-touch attribution and budget patterns.

Download the dataset from UCI and place it at `data/raw/Online Retail.xlsx`.
For quick inspection, a small sample is included in `data/sample/online_retail_sample.csv`.
Raw data is not included in this repo; processed files are derived from the UCI dataset for reproducibility.
Acquisition channels and marketing spend are simulated with a fixed seed in `scripts/build_sqlite_db.py`.

---

## Analytical Approach
The project follows a structured, business-oriented analytics workflow:

1. **Data Exploration & Understanding**
   Initial assessment of data quality, coverage, and limitations.

2. **Data Preparation & Feature Engineering**
   Cleaning, UK market filtering, revenue construction, and customer-level aggregation.

3. **Marketing Performance Analysis**
   Channel-level spend, customer acquisition cost (CAC), and efficiency metrics.

4. **Customer Lifetime Value & Cohort Analysis**
   - Customer-level LTV
   - Repeat behaviour and lifespan
   - Robust LTV estimation using trimmed means
   - LTV-to-CAC comparison by channel

5. **Business Insights & Recommendations**
   Clear, actionable guidance on budget allocation and growth strategy.

---

## Project Structure

```
data/
  raw/
    .gitkeep
    Online Retail.xlsx
  sample/
    online_retail_sample.csv
  processed/
    orders_uk_sales.csv
    customer_acquisition_base.csv
notebooks/
  01_data_exploration.ipynb
  02_data_understanding.ipynb
  03_data_preparation.ipynb
  04_marketing_performance.ipynb
  05_ltv_channel_analysis.ipynb
  06_business_insights_and_recommendations.ipynb
sql/
  01_orders_aggregation.sql
  02_customer_ltv.sql
  03_channel_cac.sql
  04_ltv_to_cac.sql
  05_retention_cohorts.sql
scripts/
  build_sqlite_db.py
```
EXECUTIVE_SUMMARY.md
README.md

---

## Tools & Skills Demonstrated
- Python (pandas, numpy)
- Data cleaning and feature engineering
- Cohort and retention analysis
- Customer lifetime value (LTV) modelling
- Marketing unit economics (CAC, LTV/CAC)
- Business-focused analytics storytelling
- Core metrics reproduced in SQL (see sql/)

--- 

## SQL Reproducibility (SQLite)
1) Build a local DB:
   `.\.venv\Scripts\python scripts\build_sqlite_db.py`
2) Open `uk_marketing.db` in VS Code (SQLite extension) and run queries from `sql/`.

---

## Environment Setup
Tested with Python 3.12.8.

```
python -m venv .venv
.\.venv\Scripts\activate
python -m pip install -r requirements.txt
```

---

## Key Takeaway
Optimising marketing performance requires shifting focus from short-term acquisition metrics to long-term customer value. Channels that appear efficient at acquisition can materially underperform once customer quality and retention are considered.

---

## Notes
This project is designed as a **realistic portfolio case**, reflecting how marketing data is often incomplete in practice and requires analytical judgement, assumptions, and validation rather than purely mechanical analysis.
