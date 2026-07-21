SET ECHO ON
SET FEEDBACK ON
SET LINESIZE 200
SET PAGESIZE 100
SET DEFINE OFF
SPOOL "C:\Users\Nehal Sahu\Desktop\labs\03_lab3_single_row_functions_output.txt"

PROMPT ===================== LAB 3: Single-Row Functions =====================

SELECT SYSDATE AS "Date" FROM dual;

-- lab_03_02.sql
SELECT employee_id, last_name, salary, ROUND(salary*1.155) AS "New Salary"
FROM employees;

-- lab_03_04.sql
SELECT employee_id, last_name, salary,
       ROUND(salary*1.155) AS "New Salary",
       ROUND(salary*1.155) - salary AS "Increase"
FROM employees;

-- Names starting with J, A, or M
SELECT INITCAP(last_name) AS "Name", LENGTH(last_name) AS "Length"
FROM employees
WHERE SUBSTR(last_name,1,1) IN ('J','A','M')
ORDER BY last_name;

-- Case-insensitive version, using the assignment's example letter 'H' (no prompt)
SELECT INITCAP(last_name) AS "Name", LENGTH(last_name) AS "Length"
FROM employees
WHERE UPPER(SUBSTR(last_name,1,1)) = UPPER('H')
ORDER BY last_name;

-- Months worked
SELECT last_name, CEIL(MONTHS_BETWEEN(SYSDATE, hire_date)) AS MONTHS_WORKED
FROM employees
ORDER BY MONTHS_WORKED;

-- Salary padded with $
SELECT last_name, LPAD(salary,15,'$') AS SALARY FROM employees;

-- Salary in asterisks
SELECT RPAD(SUBSTR(last_name,1,8), 10) ||
       RPAD('*', TRUNC(salary/1000), '*') AS EMPLOYEES_AND_THEIR_SALARIES
FROM employees
ORDER BY salary DESC;

-- Tenure in weeks, department 90
SELECT last_name, TRUNC((SYSDATE - hire_date)/7) AS TENURE
FROM employees
WHERE department_id = 90
ORDER BY TENURE DESC;



SPOOL OFF
