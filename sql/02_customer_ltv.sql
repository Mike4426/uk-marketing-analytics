-- Customer-level LTV by acquisition channel.
-- Assumes tables:
--   orders_uk_sales (InvoiceNo, CustomerID, order_datetime, revenue, items, unique_skus)
--   acq_channels (CustomerID, acquisition_channel, acquisition_datetime)

WITH orders_ltv AS (
  SELECT
    o.CustomerID,
    a.acquisition_channel,
    o.InvoiceNo,
    o.order_datetime,
    o.revenue
  FROM orders_uk_sales o
  JOIN acq_channels a
    ON o.CustomerID = a.CustomerID
),
customer_ltv AS (
  SELECT
    CustomerID,
    acquisition_channel,
    SUM(revenue) AS total_revenue,
    COUNT(DISTINCT InvoiceNo) AS orders_count,
    MIN(order_datetime) AS first_order,
    MAX(order_datetime) AS last_order
  FROM orders_ltv
  GROUP BY CustomerID, acquisition_channel
)
SELECT
  CustomerID,
  acquisition_channel,
  total_revenue,
  orders_count,
  CAST(julianday(last_order) - julianday(first_order) AS INTEGER) AS customer_lifespan_days
FROM customer_ltv
ORDER BY total_revenue DESC
LIMIT 20;
