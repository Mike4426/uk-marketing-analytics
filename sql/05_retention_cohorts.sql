-- Monthly retention and revenue retention by acquisition cohort.
-- Assumes tables:
--   orders_uk_sales (InvoiceNo, CustomerID, order_datetime, revenue)
--   acq_channels (CustomerID, acquisition_datetime)

WITH orders_ltv AS (
  SELECT
    o.CustomerID,
    o.order_datetime,
    o.revenue,
    a.acquisition_datetime
  FROM orders_uk_sales o
  JOIN acq_channels a
    ON o.CustomerID = a.CustomerID
),
cohort_base AS (
  SELECT
    CustomerID,
    date(acquisition_datetime, 'start of month') AS acquisition_month,
    date(order_datetime, 'start of month') AS order_month,
    revenue
  FROM orders_ltv
),
cohort_indexed AS (
  SELECT
    acquisition_month,
    order_month,
    revenue,
    ((strftime('%Y', order_month) - strftime('%Y', acquisition_month)) * 12
     + (strftime('%m', order_month) - strftime('%m', acquisition_month))) AS cohort_month_index,
    CustomerID
  FROM cohort_base
),
retention AS (
  SELECT
    acquisition_month,
    cohort_month_index,
    COUNT(DISTINCT CustomerID) AS customers
  FROM cohort_indexed
  GROUP BY acquisition_month, cohort_month_index
),
revenue_retention AS (
  SELECT
    acquisition_month,
    cohort_month_index,
    SUM(revenue) AS revenue
  FROM cohort_indexed
  GROUP BY acquisition_month, cohort_month_index
)
SELECT
  r.acquisition_month,
  r.cohort_month_index,
  r.customers,
  rr.revenue
FROM retention r
JOIN revenue_retention rr
  ON r.acquisition_month = rr.acquisition_month
 AND r.cohort_month_index = rr.cohort_month_index
ORDER BY r.acquisition_month, r.cohort_month_index;
