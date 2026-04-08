/*Revenue per channel */
SELECT sales_channel, SUM(amount) AS revenue
FROM clinic_sales
WHERE YEAR(datetime)=2021
GROUP BY sales_channel;

/* Top 10 customers by revenue */
SELECT uid, SUM(amount) AS total
FROM clinic_sales
WHERE YEAR(datetime)=2021
GROUP BY uid
ORDER BY total DESC
LIMIT 10;

// Profit
SELECT MONTH(cs.datetime) AS month,
SUM(cs.amount) AS revenue,
SUM(e.amount) AS expense,
(SUM(cs.amount) - SUM(e.amount)) AS profit
FROM clinic_sales cs
JOIN expenses e ON cs.cid = e.cid
GROUP BY MONTH(cs.datetime);