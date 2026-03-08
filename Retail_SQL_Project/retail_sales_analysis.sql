-- Retail Sales & Profitability Analysis
-- Shahil Acharya

-- A1: Calculate total company performance
SELECT
SUM(Sales) AS total_revenue,
SUM(Profit) AS total_profit,
ROUND(SUM(Profit) * 100.0 / SUM(Sales),2) AS profit_margin_percent
FROM orders;

-- B1: Identify strongest performing regions by total profit
SELECT Region,
ROUND(SUM(Sales),2) AS revenue,
ROUND(SUM(Profit),2) AS profit,
ROUND(SUM(Profit) * 100.0 / SUM(Sales),2) AS profit_margin_percent
FROM orders
GROUP BY Region
ORDER BY profit_margin_percent DESC;

-- B2: Top 2 regions by Profit
SELECT Region,
ROUND(SUM(Profit),2) AS total_profit
FROM orders
GROUP BY Region
ORDER BY total_profit DESC
LIMIT 2;

-- B3: Bottom 2 regions by Profit
SELECT Region,
ROUND(SUM(Profit),2) AS total_profit
FROM orders
GROUP BY Region
ORDER BY total_profit ASC
LIMIT 2;

-- C1: Category revenue, profit, and margin
SELECT Category,
ROUND(SUM(Sales),2) AS revenue,
ROUND(SUM(Profit),2) AS profit,
ROUND(SUM(Profit) * 100.0 / SUM(Sales),2) AS profit_margin_percent
FROM orders
GROUP BY Category
ORDER BY profit_margin_percent DESC;

-- D1: Top 10 customers by revenue
SELECT "Customer Name",
ROUND(SUM(Sales),2) AS revenue,
ROUND(SUM(Profit),2) AS profit,
ROUND(SUM(Profit) * 100.0 / SUM(Sales),2) AS profit_margin_percent
FROM orders
GROUP BY "Customer Name"
ORDER BY revenue DESC
LIMIT 10;

-- D2: Top 10 customers with the worst total profit
SELECT "Customer Name",
ROUND(SUM(Sales),2) AS revenue,
ROUND(SUM(Profit),2) AS profit,
ROUND(SUM(Profit) * 100.0 / SUM(Sales),2) AS profit_margin_percent
FROM orders
GROUP BY "Customer Name"
HAVING SUM(Profit) < 0
ORDER BY profit ASC
LIMIT 10;