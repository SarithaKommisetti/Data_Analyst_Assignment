USE clinic_data; 

SELECT SUM(amount) AS total_amount
FROM clinic_sales 
GROUP BY sales_channel; 

SELECT customer.name 
FROM customer
JOIN clinic_sales
ON customer.uid=clinic_sales.uid 
ORDER BY clinic_sales.amount DESC 
LIMIT 10;

SELECT MONTH(STR_TO_DATE(clinic_sales.datetime, '%Y-%m-%d %H:%i:%s')) AS month,
SUM(clinic_sales.amount) AS revenue,
SUM(expenses.amount) AS expenses_amount,SUM(clinic_sales.amount-expenses.amount) AS profit,
CASE 
WHEN(SUM(clinic_sales.amount-expenses.amount))> 0 THEN 'profitable'
ELSE 'not-Profitable'
END AS status 
FROM clinic_sales JOIN expenses 
ON clinic_sales.cid=expenses.cid
GROUP BY MONTH(STR_TO_DATE(clinic_sales.datetime, '%Y-%m-%d %H:%i:%s'));

SELECT clinics.cid AS cid,clinics.city AS city,
SUM(clinic_sales.amount) AS revenue,
SUM(expenses.amount) AS expenses_amount, 
SUM(clinic_sales.amount)-SUM(expenses.amount) AS profit 
FROM clinics JOIN clinic_sales 
ON clinics.cid=clinic_sales.cid
JOIN expenses 
ON clinic_sales.cid=expenses.cid 
GROUP BY clinics.city, clinics.cid
ORDER BY profit DESC;

SELECT clinics.cid AS cid,clinics.state AS state,
SUM(clinic_sales.amount) AS revenue,
SUM(expenses.amount) AS expenses_amount, 
SUM(clinic_sales.amount)-SUM(expenses.amount) AS profit 
FROM clinics JOIN clinic_sales 
ON clinics.cid=clinic_sales.cid
JOIN expenses 
ON clinic_sales.cid=expenses.cid 
GROUP BY clinics.state, clinics.cid
ORDER BY profit DESC
LIMIT 1 OFFSET 1;