-- LTV to CAC by channel.
-- Assumes tables:
--   orders_uk_sales (InvoiceNo, CustomerID, order_datetime, revenue)
--   acq_channels (CustomerID, acquisition_channel)
--   channel_spend (date, channel, daily_spend)

WITH orders_ltv AS (
  SELECT
    o.CustomerID,
    a.acquisition_channel,
    o.InvoiceNo,
    o.revenue
  FROM orders_uk_sales o
  JOIN acq_channels a
    ON o.CustomerID = a.CustomerID
),
ltv_channel AS (
  SELECT
    acquisition_channel,
    AVG(revenue) AS avg_ltv
  FROM (
    SELECT
      CustomerID,
      acquisition_channel,
      SUM(revenue) AS revenue
    FROM orders_ltv
    GROUP BY CustomerID, acquisition_channel
  )
  GROUP BY acquisition_channel
),
spend_agg AS (
  SELECT
    channel,
    SUM(daily_spend) AS total_spend
  FROM channel_spend
  GROUP BY channel
),
channel_customers AS (
  SELECT
    acquisition_channel AS channel,
    COUNT(DISTINCT CustomerID) AS customers
  FROM acq_channels
  GROUP BY acquisition_channel
),
cac AS (
  SELECT
    s.channel,
    s.total_spend * 1.0 / c.customers AS CAC
  FROM spend_agg s
  JOIN channel_customers c
    ON s.channel = c.channel
)
SELECT
  l.acquisition_channel AS channel,
  l.avg_ltv,
  c.CAC,
  l.avg_ltv / c.CAC AS LTV_to_CAC
FROM ltv_channel l
JOIN cac c
  ON l.acquisition_channel = c.channel
ORDER BY LTV_to_CAC DESC;
