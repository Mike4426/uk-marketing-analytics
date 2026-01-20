-- Channel-level CAC using simulated spend and acquisition channels.
-- Assumes tables:
--   channel_spend (date, channel, daily_spend)
--   acq_channels (CustomerID, acquisition_channel)

WITH spend_agg AS (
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
)
SELECT
  s.channel,
  s.total_spend,
  c.customers,
  s.total_spend * 1.0 / c.customers AS CAC
FROM spend_agg s
JOIN channel_customers c
  ON s.channel = c.channel
ORDER BY CAC;
