SET ECHO ON
SET FEEDBACK ON
SET LINESIZE 200
SET PAGESIZE 100
SET DEFINE OFF
SPOOL "C:\Users\Nehal Sahu\Desktop\labs\07_lab7_subqueries_output.txt"

PROMPT ===================== LAB 7: Subqueries =====================

-- Using the assignment's example name 'Zlotkey' (no prompt)
SELECT last_name, hire_date
FROM employees
WHERE department_id = (SELECT department_id FROM employees WHERE last_name = 'Zlotkey')
AND last_name != 'Zlotkey';

SELECT employee_id, last_name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees)
ORDER BY salary ASC;

-- lab_07_03.sql
SELECT employee_id, last_name
FROM employees
WHERE department_id IN (SELECT department_id FROM employees WHERE last_name LIKE '%u%');

-- lab_07_04.sql (location_id hardcoded to 1700, no prompt)
SELECT last_name, department_id, job_id
FROM employees
WHERE department_id IN (SELECT department_id FROM departments WHERE location_id = 1700);

-- Reports to King (this schema has 2 employees named King, so filter by job to get the President)
SELECT last_name, salary
FROM employees
WHERE manager_id = (SELECT employee_id FROM employees WHERE last_name = 'King' AND job_id = 'AD_PRES');

-- Executive department
SELECT department_id, last_name, job_id
FROM employees
WHERE department_id = (SELECT department_id FROM departments WHERE department_name = 'Executive');

-- Salary more than any in department 60
SELECT last_name
FROM employees
WHERE salary > ANY (SELECT salary FROM employees WHERE department_id = 60);

-- lab_07_08.sql
SELECT employee_id, last_name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees)
AND department_id IN (SELECT department_id FROM employees WHERE last_name LIKE '%u%');



SPOOL OFF
