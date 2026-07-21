SET ECHO ON
SET FEEDBACK ON
SET LINESIZE 200
SET PAGESIZE 100
SET DEFINE OFF
SPOOL "C:\Users\Nehal Sahu\Desktop\labs\08_lab8_set_operators_output.txt"

PROMPT ===================== LAB 8: Set Operators =====================

SELECT DISTINCT department_id FROM employees
MINUS
SELECT department_id FROM employees WHERE job_id = 'ST_CLERK';

SELECT country_id, country_name FROM countries
MINUS
SELECT c.country_id, c.country_name
FROM countries c
JOIN locations l ON c.country_id = l.country_id
JOIN departments d ON l.location_id = d.location_id;

SELECT job_id, department_id FROM employees WHERE department_id = 10
UNION ALL
SELECT job_id, department_id FROM employees WHERE department_id = 50
UNION ALL
SELECT job_id, department_id FROM employees WHERE department_id = 20;

SELECT employee_id, job_id FROM employees
INTERSECT
SELECT employee_id, job_id FROM job_history
WHERE (employee_id, start_date) IN
      (SELECT employee_id, MIN(start_date) FROM job_history GROUP BY employee_id);

SELECT last_name, department_id, TO_CHAR(NULL) FROM employees
UNION
SELECT TO_CHAR(NULL), department_id, department_name FROM departments;



SPOOL OFF
