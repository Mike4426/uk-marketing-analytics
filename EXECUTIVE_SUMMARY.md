# UK Marketing Performance & Customer Behaviour Analytics

## Executive Summary

**Objective**
Evaluate the long-term value and acquisition efficiency of key marketing channels for a UK-based e-commerce business, moving beyond short-term conversion metrics towards sustainable unit economics (LTV, CAC, retention).

---

## Dataset & Scope
- ~16.6k UK orders across ~3.9k customers
- Transaction-level revenue data (2010-2011)
- Customer acquisition modelled via first-touch attribution
- Marketing spend simulated to reflect realistic channel-level investment patterns

The analysis focuses exclusively on the **UK market**, which accounts for over 90% of transactions in the source data.
Source: UCI Online Retail Dataset (https://archive.ics.uci.edu/dataset/352/online+retail). Raw data is not included in this repo.

---

## Key Insights

### 1. Customer value is highly skewed
Average LTV is significantly inflated by a small number of high-value customers. When controlling for outliers using a trimmed mean (5-95 percentile), typical customer value is materially lower but far more stable across channels.

### 2. Email delivers the strongest unit economics
Email shows the highest LTV-to-CAC ratio (>40), driven by very low acquisition cost, strong repeat purchase behaviour, and stable customer lifespans.

### 3. Organic Search provides reliable baseline growth
Organic Search combines low CAC with consistent repeat behaviour, making it a dependable foundation for scalable growth.

### 4. Paid Search converts intent, but at a cost
Despite strong intent signals and high order values, elevated CAC significantly limits Paid Search profitability without continuous optimisation.

### 5. Paid Social and Display underperform on efficiency
Both channels generate acquisition volume but fail to justify spend under a long-term value lens.

---

## Recommendations

### Scale & Invest
- **Email**: prioritise lifecycle automation, CRM-led growth, and retention campaigns.
- **Organic Search**: continue investment in SEO and content-driven demand capture.

### Optimise
- **Paid Search**: focus on query-level pruning, audience segmentation, and landing page conversion improvements.

### Limit / Reallocate
- **Paid Social**: reduce prospecting spend; refocus on remarketing and retention.
- **Display**: cap spend and evaluate via assisted conversions rather than direct LTV.

---

## Business Impact
Reallocating budget away from high-CAC channels towards Email and Organic initiatives is likely to increase overall marketing ROI and contribution margin, even if top-line acquisition volume remains flat.

---

## Assumptions & Limitations
- Acquisition channels are simulated using a first-touch attribution model.
- Marketing spend data is synthetic and intended for directional insights only.
- LTV is calculated within an observed time window and does not include future revenue.

---

## Project Structure

```
data/
  raw/
  sample/
  processed/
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

---

## Tools & Skills Demonstrated
- Python (pandas, numpy)
- Data cleaning & feature engineering
- Cohort & LTV analysis
- Marketing performance & unit economics
- Business-oriented analytics storytelling
- Core metrics reproduced in SQL (see sql/)
