
SELECT
    strftime('%Y', Date) AS year,
    strftime('%m', Date) AS month,
    SUM("Total Revenue") AS revenue,
    COUNT(DISTINCT "Transaction ID") AS order_volume
FROM
    orders
WHERE
    Date >= '2024-01-01' AND Date <= '2024-12-31'
GROUP BY
    year, month
ORDER BY
    year, month;
