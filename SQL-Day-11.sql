create database WINDOWS_FUNCTIONS;

use WINDOWS_FUNCTIONS;

SELECT * FROM employees;

SELECT 
    employee_id,
    employee_name,
    department_name,
    hire_date,
    salary,
    LAG(salary) OVER () AS prev_salary,
    LAG(employee_name) OVER () AS prev_name
FROM employees;

SELECT 
    employee_id,
    employee_name,
    department_name,
    hire_date,
    salary,
    LAG(salary) OVER (PARTITION BY department_name ORDER BY hire_date asc) AS prev_salary
    -- LAG(employee_name) OVER (PARTITION BY department_name ORDER BY hire_date) AS prev_name
FROM employees;

SELECT 
    employee_id,
    employee_name,
    department_name,
    hire_date,
    salary,
    LEAD(salary) OVER (PARTITION BY department_name ORDER BY hire_date asc) AS next_salary
    -- LEAD(employee_name) OVER (PARTITION BY department_name ORDER BY hire_date asc) AS next_name
FROM employees;


SELECT 
    employee_id,
    employee_name,
    department_name,
    hire_date,
    salary,
    LAG(salary,1) OVER (PARTITION BY department_name ORDER BY hire_date) AS prev_salary1,
    LAG(salary,2) OVER (PARTITION BY department_name ORDER BY hire_date) AS prev_salary2,
    LAG(salary,3) OVER (PARTITION BY department_name ORDER BY hire_date) AS prev_salary3,
    LAG(salary,4) OVER (PARTITION BY department_name ORDER BY hire_date) AS prev_salary4
FROM employees;


SELECT 
    employee_id,
    employee_name,
    department_name,
    hire_date,
    salary,
    LEAD(salary,1) OVER (PARTITION BY department_name ORDER BY hire_date) AS next_salary1,
    LEAD(salary,2) OVER (PARTITION BY department_name ORDER BY hire_date) AS next_salary2,
    LEAD(salary,3) OVER (PARTITION BY department_name ORDER BY hire_date) AS next_salary3,
    LEAD(salary,4) OVER (PARTITION BY department_name ORDER BY hire_date) AS next_salary4
FROM employees;

# emp name, dept, sal 



(SELECT sub.* FROM 
(
SELECT e.*, 
DENSE_RANK() OVER(partition by department_name ORDER BY salary DESC) AS rnk
FROM employees e
)sub
WHERE sub.rnk = 2);

# WITH cte_table_name AS ()

WITH 2nd_hig_sal AS (SELECT e.*, 
DENSE_RANK() OVER(partition by department_name ORDER BY salary DESC) AS rnk
FROM employees e)

SELECT * FROM 2nd_hig_sal WHERE rnk = 2;

WITH 2nd_hig_sal AS (SELECT e.*, 
DENSE_RANK() OVER(partition by department_name ORDER BY salary DESC) AS rnk
FROM employees e)

SELECT * FROM 2nd_hig_sal WHERE rnk < 4 ;

SELECT *, 
ROW_NUMBER() OVER(partition by salary) AS salary_ROW_NUMBER
FROM employees
WHERE department_name IN ('Human Resources');

SELECT *, 
ROW_NUMBER() OVER() AS salary_ROW_NUMBER
FROM employees
WHERE department_name IN ('Human Resources');

WITH dedupl AS (
SELECT *, 
ROW_NUMBER() OVER(partition by salary) AS rnk
FROM employees
WHERE department_name IN ('Human Resources')
)

SELECT * FROM dedupl WHERE rnk > 1;

SELECT employee_id, employee_name, hire_date, department_name, salary,COUNT(*) AS cnt FROM employees
GROUP BY employee_id, employee_name, hire_date, department_name, salary
having COUNT(*) > 1;

SELECT salary,COUNT(*) AS cnt FROM employees
GROUP BY salary
having COUNT(*) > 1;

=====
create database WINDOWS_FUNCTIONS;

use WINDOWS_FUNCTIONS;


SELECT 
employee_id, 
employee_name, 
hire_date, 
department_name, 
salary 
FROM employees;

SELECT 
    employee_id,
    employee_name,
    department_name,
    hire_date,
    salary,
    LAG(salary) OVER () AS prev_salary,
   LAG(employee_name) OVER () AS prev_name
FROM employees;

SELECT 
    employee_id,
    employee_name,
    department_name,
    hire_date,
    salary,
    LAG(salary) OVER (PARTITION BY department_name ORDER BY hire_date asc) AS prev_salary
    -- LAG(employee_name) OVER (PARTITION BY department_name ORDER BY hire_date) AS prev_name
FROM employees;


SELECT 
    employee_id,
    employee_name,
    department_name,
    hire_date,
    salary,
    LEAD(salary) OVER () AS next_salary
    -- LAG(employee_name) OVER () AS prev_name
FROM employees;

SELECT 
    employee_id,
    employee_name,
    department_name,
    hire_date,
    salary,
    LEAD(salary) OVER (PARTITION BY department_name ORDER BY hire_date asc) AS next_salary
    -- LEAD(employee_name) OVER (PARTITION BY department_name ORDER BY hire_date asc) AS next_name
FROM employees;


SELECT 
    employee_id,
    employee_name,
    department_name,
    hire_date,
    salary,
    LAG(salary) OVER (PARTITION BY department_name ORDER BY hire_date asc) AS prev0_salary,
    LAG(salary,1) OVER (PARTITION BY department_name ORDER BY hire_date asc) AS prev1_salary,
    LAG(salary,2) OVER (PARTITION BY department_name ORDER BY hire_date asc) AS prev2_salary,
    LAG(salary,3) OVER (PARTITION BY department_name ORDER BY hire_date asc) AS prev3_salary,
    LAG(salary,4) OVER (PARTITION BY department_name ORDER BY hire_date asc) AS prev4_salary
FROM employees;

SELECT 
    employee_id,
    employee_name,
    department_name,
    hire_date,
    salary,
    LEAD(salary) OVER (PARTITION BY department_name ORDER BY hire_date asc) AS next0_salary,
    LEAD(salary,1) OVER (PARTITION BY department_name ORDER BY hire_date asc) AS next1_salary,
    LEAD(salary,2) OVER (PARTITION BY department_name ORDER BY hire_date asc) AS next2_salary,
    LEAD(salary,3) OVER (PARTITION BY department_name ORDER BY hire_date asc) AS next3_salary
FROM employees;

SELECT sub2.*, "TEST" AS new FROM 
(SELECT sub.* FROM 
(SELECT *, 
DENSE_RANK() OVER(partition by department_name ORDER BY salary DESC) AS rnk
FROM employees)sub
WHERE rnk = 2)sub2
WHERE sub2.salary >= 61000.00;


SELECT * FROM (SELECT *, 
DENSE_RANK() OVER(partition by department_name ORDER BY salary DESC) AS rnk
FROM employees)sub
WHERE rnk = 2;

# WITH temp_table_name AS (logic)   ---- CTE

WITH employees_temp AS (SELECT *, 
DENSE_RANK() OVER(partition by department_name ORDER BY salary DESC) AS rnk
FROM employees)

SELECT * FROM employees_temp WHERE rnk = 2;

SELECT *, 
DENSE_RANK() OVER(partition by department_name ORDER BY salary DESC) AS rnk
FROM employees;
















