SET ECHO ON
SET FEEDBACK ON
SET LINESIZE 200
SET PAGESIZE 100
SET DEFINE OFF
SPOOL "C:\Users\Nehal Sahu\Desktop\labs\05_lab5_group_functions_output.txt"

PROMPT ===================== LAB 5: Group Functions =====================

-- True/False conceptual questions (not SQL - answer for your written submission):
-- 1) Group functions work across many rows to produce one result per group.  TRUE
-- 2) Group functions include nulls in calculations.                          FALSE (group functions ignore NULLs, except COUNT(*))
-- 3) The WHERE clause restricts rows before inclusion in a group calculation. TRUE

-- lab_05_04.sql
SELECT ROUND(MAX(salary)) AS Maximum, ROUND(MIN(salary)) AS Minimum,
       ROUND(SUM(salary)) AS Sum, ROUND(AVG(salary)) AS Average
FROM employees;

-- lab_05_05.sql
SELECT job_id, MAX(salary) AS Maximum, MIN(salary) AS Minimum,
       SUM(salary) AS Sum, AVG(salary) AS Average
FROM employees
GROUP BY job_id;

-- Count by job
SELECT job_id, COUNT(*) FROM employees GROUP BY job_id;

-- lab_05_06.sql, using the assignment's example job title 'IT_PROG' (no prompt)
SELECT job_id, COUNT(*)
FROM employees
WHERE job_id = 'IT_PROG'
GROUP BY job_id;

-- Number of managers
SELECT COUNT(DISTINCT manager_id) AS "Number of Managers" FROM employees;

-- Difference between highest and lowest salary
SELECT MAX(salary) - MIN(salary) AS DIFFERENCE FROM employees;

-- Lowest paid employee per manager
SELECT manager_id, MIN(salary)
FROM employees
WHERE manager_id IS NOT NULL
GROUP BY manager_id
HAVING MIN(salary) > 6000
ORDER BY MIN(salary) DESC;

-- Total hired per year
SELECT COUNT(*) "TOTAL",
       SUM(DECODE(TO_CHAR(hire_date,'YYYY'),1995,1,0)) "1995",
       SUM(DECODE(TO_CHAR(hire_date,'YYYY'),1996,1,0)) "1996",
       SUM(DECODE(TO_CHAR(hire_date,'YYYY'),1997,1,0)) "1997",
       SUM(DECODE(TO_CHAR(hire_date,'YYYY'),1998,1,0)) "1998"
FROM employees;

-- Matrix query
SELECT job_id "Job",
       SUM(DECODE(department_id,20,salary)) "Dept 20",
       SUM(DECODE(department_id,50,salary)) "Dept 50",
       SUM(DECODE(department_id,80,salary)) "Dept 80",
       SUM(DECODE(department_id,90,salary)) "Dept 90",
       SUM(salary) "Total"
FROM employees
WHERE department_id IN (20,50,80,90)
GROUP BY job_id;



SPOOL OFF
