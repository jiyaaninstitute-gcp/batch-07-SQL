-- DAY 6 


use amazon;

select * FROM amazonsales;

SELECT * 
FROM amazonsales
WHERE Customer_Phone IS NOT NULL;


SELECT * 
FROM amazonsales
WHERE Customer_Phone = '';

INSERT INTO amazonsales 
(Transaction_ID, Customer_ID, Customer_Name, Customer_Phone, Customer_Email, Product, Category, Quantity, Price, Total_Amount, Country, Date) VALUES
('T0028', 'C101', 'Brian Gardner','', 'stonecheryl@johnson.com', 'Mobile', 'Electronics', 3, 50, 150, 'UK', '2025-09-01');

SELECT * 
FROM amazonsales
WHERE Customer_Phone = 'NULL';

INSERT INTO amazonsales 
(Transaction_ID, Customer_ID, Customer_Name, Customer_Phone, Customer_Email, Product, Category, Quantity, Price, Total_Amount, Country, Date) VALUES
('T0028', 'C101', 'Brian Gardner','NULL', 'stonecheryl@johnson.com', 'Mobile', 'Electronics', 3, 50, 150, 'UK', '2025-09-01');

INSERT INTO amazonsales 
(Transaction_ID, Customer_ID, Customer_Name, Customer_Phone, Customer_Email, Product, Category, Quantity, Price, Total_Amount, Country, Date) VALUES
('T0027', 'C101', 'Brian Gardner',null, 'stonecheryl@johnson.com', 'Mobile', 'Electronics', 3, 50, 150, 'UK', '2025-09-01');

INSERT INTO amazonsales 
(Transaction_ID, Customer_ID, Customer_Name, Customer_Phone, Customer_Email, Product, Category, Quantity, Price, Total_Amount, Country, Date) VALUES
('T0028', 'C101', 'Brian Gardner',null, 'stonecheryl@johnson.com', 'Mobile', 'Electronics', 3, 50, 150, 'UK', '2025-09-01');


SELECT * 
FROM amazonsales
WHERE Customer_Phone is null;

SELECT * 
FROM amazonsales
WHERE Customer_Phone is not null;


SELECT Customer_Name, Customer_Email
FROM amazonsales
WHERE Customer_Email LIKE '%@yahoo.com';

SELECT Customer_Name, Customer_ID
FROM amazonsales
WHERE Customer_ID LIKE 'C10%';

SELECT Customer_Name, Customer_ID
FROM amazonsales
WHERE Customer_ID LIKE 'C11%';

SELECT Customer_Name, Customer_ID
FROM amazonsales
WHERE Customer_ID LIKE '%3';


select * FROM amazonsales WHERE Customer_Email LIKE '%@yahoo.com'; 

select * FROM amazonsales WHERE Customer_Email LIKE '%@gmail.com';

select * FROM amazonsales where Customer_Name like 'a%';

select * FROM amazonsales where Customer_Name like '%se';

select * FROM amazonsales where Customer_Name like '%se%';

select * FROM amazonsales WHERE Customer_Email LIKE '%80%';

SELECT  *
FROM amazonsales
WHERE Date BETWEEN '2025-01-01' AND '2025-09-05';

select * FROM amazonsales WHERE Customer_Email LIKE '%ck%';


SELECT  Customer_Name, Customer_Phone, Customer_Email, Date
FROM amazonsales
WHERE Date BETWEEN '2025-08-01' AND '2025-09-01';


SELECT
	*,
	CASE 
		WHEN Category = 'Electronics' THEN 0
		WHEN Category = 'Fashion' THEN 1
		WHEN Category = 'Furniture' THEN 2
		WHEN Category = 'Stationary' THEN 3
		ELSE 
		Category 
        END AS Category_code
FROM amazonsales;

SELECT
	*,
	CASE 
		WHEN Category = 'Electronics' THEN "ZERO"
		WHEN Category = 'Fashion' THEN 1
		WHEN Category = 'Furniture' THEN 2
		ELSE 
		Category 
        END 
		AS Category_code
FROM amazonsales;

SELECT
	*,
	CASE 
		WHEN Category = 'Electronics' THEN "ZERO"
		WHEN Category = 'Fashion' THEN 1
		WHEN Category = 'Furniture' THEN 2
        END AS Category_code
FROM amazonsales;

# SUM(), AVG(), MIN(), MAX(), COUNT()

SELECT SUM(Total_Amount) AS Total_sum  FROM amazonsales;

SELECT AVG(Total_Amount) AS AVG  FROM amazonsales;

SELECT MAX(Total_Amount) AS MAX  FROM amazonsales;

SELECT MIN(Total_Amount) AS MIN  FROM amazonsales;

SELECT COUNT(Total_Amount) AS MIN  FROM amazonsales;

SELECT COUNT(*) FROM amazonsales;


Transaction_ID, Customer_ID, Customer_Name, Customer_Phone, Customer_Email, user_mailid, Product, Category, Category_code, Quantity, Price, Total_Amount, Country, Date, STATUS

user_mailid
STATUS
Category_code