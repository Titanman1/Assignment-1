SET ECHO ON
SET FEEDBACK ON
SET LINESIZE 200
SET PAGESIZE 100
SET DEFINE OFF
SPOOL "C:\Users\Nehal Sahu\Desktop\labs\01_lab1_retrieving_data_output.txt"

PROMPT ===================== LAB 1: Retrieving Data =====================

-- Structure of DEPARTMENTS and EMPLOYEES tables
DESCRIBE departments;
DESCRIBE employees;

-- lab_01_05.sql
SELECT employee_id, last_name, job_id, hire_date AS startdate
FROM employees;

-- Unique job IDs
SELECT DISTINCT job_id FROM employees;

-- lab_01_08 (column headings)
SELECT employee_id "Emp #", last_name "Employee", job_id "Job", hire_date "Hire Date"
FROM employees;

-- Employee and Title
SELECT last_name || ', ' || job_id AS "Employee and Title"
FROM employees;

-- THE_OUTPUT (all columns comma separated, includes generated username)
SELECT employee_id || ',' || first_name || ',' || last_name || ',' ||
       UPPER(SUBSTR(first_name,1,1) || last_name) || ',' ||
       phone_number || ',' || job_id || ',' || manager_id || ',' ||
       hire_date || ',' || salary || ',' || commission_pct || ',' ||
       department_id AS THE_OUTPUT
FROM employees;



SPOOL OFF
