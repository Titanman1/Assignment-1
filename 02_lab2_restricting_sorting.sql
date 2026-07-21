SET ECHO ON
SET FEEDBACK ON
SET LINESIZE 200
SET PAGESIZE 100
SET DEFINE OFF
SPOOL "C:\Users\Nehal Sahu\Desktop\labs\02_lab2_restricting_sorting_output.txt"

PROMPT ===================== LAB 2: Restricting and Sorting =====================

-- lab_02_01.sql
SELECT last_name, salary FROM employees WHERE salary > 12000;

-- Employee 176
SELECT last_name, department_id FROM employees WHERE employee_id = 176;

-- lab_02_03.sql
SELECT last_name, salary FROM employees WHERE salary NOT BETWEEN 5000 AND 12000;

-- Matos and Taylor, ordered by hire date
SELECT last_name, job_id, hire_date
FROM employees
WHERE last_name IN ('Matos','Taylor')
ORDER BY hire_date ASC;

-- Departments 20 or 50
SELECT last_name, department_id
FROM employees
WHERE department_id IN (20,50)
ORDER BY last_name ASC;

-- lab_02_06.sql
SELECT last_name AS "Employee", salary AS "Monthly Salary"
FROM employees
WHERE salary BETWEEN 5000 AND 12000
AND department_id IN (20,50);

-- Hired in 1994
SELECT last_name, hire_date FROM employees WHERE hire_date LIKE '%94';

-- No manager
SELECT last_name, job_id FROM employees WHERE manager_id IS NULL;

-- Commission, sorted by numeric position
SELECT last_name, salary, commission_pct
FROM employees
WHERE commission_pct IS NOT NULL
ORDER BY 2 DESC, 3 DESC;

-- lab_02_10.sql (using the assignment's example value of 12000, no prompt)
SELECT last_name, salary FROM employees WHERE salary > 12000;

-- Manager-based report - the assignment's three test cases, run directly (no prompt)
-- manager_id = 103, sorted by last_name
SELECT employee_id, last_name, salary, department_id
FROM employees WHERE manager_id = 103 ORDER BY last_name;

-- manager_id = 201, sorted by salary
SELECT employee_id, last_name, salary, department_id
FROM employees WHERE manager_id = 201 ORDER BY salary;

-- manager_id = 124, sorted by employee_id
SELECT employee_id, last_name, salary, department_id
FROM employees WHERE manager_id = 124 ORDER BY employee_id;

-- Third letter is 'a'
SELECT last_name FROM employees WHERE last_name LIKE '__a%';

-- Contains both 'a' and 'e'
SELECT last_name FROM employees WHERE last_name LIKE '%a%' AND last_name LIKE '%e%';

-- SA_REP or ST_CLERK, salary not in set
SELECT last_name, job_id, salary
FROM employees
WHERE job_id IN ('SA_REP','ST_CLERK')
AND salary NOT IN (2500,3500,7000);

-- lab_02_15.sql
SELECT last_name AS "Employee", salary AS "Monthly Salary", commission_pct
FROM employees
WHERE commission_pct = 0.2;



SPOOL OFF
