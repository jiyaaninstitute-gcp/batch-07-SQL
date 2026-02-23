SELECT 
Category,
Total_Amount
FROM amazonsales;

SELECT 
Category,
Total_Amount
FROM amazonsales
where Total_Amount > 1000;

SELECT 
Category,
sum(Total_Amount) Total_sale_Amount
FROM amazonsales
group by Category;


SELECT 
Category,
sum(Total_Amount) Total_sale_Amount
FROM amazonsales
where sum(Total_Amount) > 1000  # wrong
group by Category;

SELECT 
Category,
sum(Total_Amount) Total_sale_Amount,
avg(Total_Amount) avg_sale_Amount
FROM amazonsales
group by Category
having sum(Total_Amount) > 3000;

SELECT 
Category,
sum(Total_Amount) Total_sale_Amount
FROM amazonsales
having sum(Total_Amount) > 3000
group by Category;


SELECT  Country, SUM(Total_Amount) AS Total_Sales_amount
FROM amazonsales
WHERE Country IN ('UK','Canada','India')
GROUP BY Country
HAVING SUM(Total_Amount) > 2000
ORDER BY Country ASC 
LIMIT 1;


SELECT Country ,SUM(Total_Amount) AS Total_Sales_amount  # STEP -5
FROM amazonsales # STEP -1 
WHERE Country IN ('UK','Canada','India')  # STEP -2 
GROUP BY Country   # STEP -3
HAVING SUM(Total_Amount) > 2000  # STEP -4
ORDER BY Country ASC  # STEP -6
LIMIT 2; # STEP -7


SELECT  * # Step 3
FROM amazonsales # Step 1
WHERE Country IN ('UK','USA','India') ;# Step -2 

# List the Empno, Ename, Sal, Daily sal of all emps in the asc order of Annsal.

SELECT 
Empno, 
Ename, 
Sal,
(sal/30) AS Daily_sal
-- (sal*12) AS Annsal
FROM EMPY
order by (sal*12) asc;
