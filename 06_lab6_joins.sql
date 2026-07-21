SET ECHO ON
SET FEEDBACK ON
SET LINESIZE 200
SET PAGESIZE 100
SET DEFINE OFF
SPOOL "C:\Users\Nehal Sahu\Desktop\labs\06_lab6_joins_output.txt"

PROMPT ===================== LAB 6: Joins =====================

SELECT location_id, street_address, city, state_province, country_name
FROM locations NATURAL JOIN countries;

SELECT last_name, department_id, department_name
FROM employees JOIN departments USING (department_id);

SELECT last_name, job_id, department_id, department_name
FROM employees
JOIN departments USING (department_id)
JOIN locations USING (location_id)
WHERE city = 'Toronto';

-- lab_06_04.sql
SELECT e.last_name AS "Employee", e.employee_id AS "Emp#",
       m.last_name AS "Manager", m.employee_id AS "Mgr#"
FROM employees e JOIN employees m ON e.manager_id = m.employee_id;

-- lab_06_05.sql (include King)
SELECT e.last_name AS "Employee", e.employee_id AS "Emp#",
       m.last_name AS "Manager", m.employee_id AS "Mgr#"
FROM employees e LEFT JOIN employees m ON e.manager_id = m.employee_id
ORDER BY e.employee_id;

-- lab_06_06.sql (colleagues)
SELECT e1.department_id AS DEPARTMENT, e1.last_name AS EMPLOYEE, e2.last_name AS COLLEAGUE
FROM employees e1 JOIN employees e2
     ON e1.department_id = e2.department_id AND e1.employee_id != e2.employee_id
ORDER BY e1.department_id;

-- Job grades report
DESCRIBE job_grades;

SELECT e.last_name, e.job_id, d.department_name, e.salary, j.grade_level
FROM employees e
JOIN departments d ON e.department_id = d.department_id
JOIN job_grades j ON e.salary BETWEEN j.lowest_sal AND j.highest_sal;

-- Hired after Davies
SELECT last_name, hire_date
FROM employees
WHERE hire_date > (SELECT hire_date FROM employees WHERE last_name = 'Davies');

-- lab_06_09.sql - hired before manager
SELECT e.last_name, e.hire_date, m.last_name, m.hire_date
FROM employees e JOIN employees m ON e.manager_id = m.employee_id
WHERE e.hire_date < m.hire_date;



SPOOL OFF
