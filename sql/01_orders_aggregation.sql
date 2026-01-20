-- Aggregate transaction-level data into order-level records.
-- Assumes a table "online_retail_sample" matching the UCI dataset schema.

WITH cleaned AS (
  SELECT
    InvoiceNo,
    StockCode,
    Quantity,
    UnitPrice,
    InvoiceDate,
    CustomerID,
    Country
  FROM online_retail_sample
  WHERE Country = 'United Kingdom'
    AND InvoiceDate IS NOT NULL
    AND UnitPrice > 0
    AND Quantity > 0
    AND CustomerID IS NOT NULL
    AND CAST(InvoiceNo AS TEXT) NOT LIKE 'C%'
),
orders AS (
  SELECT
    InvoiceNo,
    CustomerID,
    MIN(InvoiceDate) AS order_datetime,
    SUM(Quantity * UnitPrice) AS revenue,
    SUM(Quantity) AS items,
    COUNT(DISTINCT StockCode) AS unique_skus
  FROM cleaned
  GROUP BY InvoiceNo, CustomerID
)
SELECT *
FROM orders
ORDER BY order_datetime
LIMIT 20;
