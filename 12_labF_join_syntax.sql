SET ECHO ON
SET FEEDBACK ON
SET LINESIZE 200
SET PAGESIZE 100
SET DEFINE OFF
SPOOL "C:\Users\Nehal Sahu\Desktop\labs\12_labF_join_syntax_output.txt"

PROMPT ===================== LAB F: Oracle Join Syntax (old-style joins) =====================

SELECT l.location_id, l.street_address, l.city, l.state_province, c.country_name
FROM locations l, countries c
WHERE l.country_id = c.country_id;

SELECT e.last_name, e.department_id, d.department_name
FROM employees e, departments d
WHERE e.department_id = d.department_id;

SELECT e.last_name, e.job_id, e.department_id, d.department_name
FROM employees e, departments d, locations l
WHERE e.department_id = d.department_id
AND d.location_id = l.location_id
AND l.city = 'Toronto';

-- lab_f_04.sql
SELECT e.last_name "Employee", e.employee_id "Emp#",
       m.last_name "Manager", m.employee_id "Mgr#"
FROM employees e, employees m
WHERE e.manager_id = m.employee_id;

-- lab_f_05.sql (outer join, include King)
SELECT e.last_name "Employee", e.employee_id "Emp#",
       m.last_name "Manager", m.employee_id "Mgr#"
FROM employees e, employees m
WHERE e.manager_id = m.employee_id (+)
ORDER BY e.employee_id;

-- lab_f_06.sql
SELECT e1.department_id "Department", e1.last_name "Employee", e2.last_name "Colleague"
FROM employees e1, employees e2
WHERE e1.department_id = e2.department_id
AND e1.employee_id != e2.employee_id
ORDER BY e1.department_id;

DESCRIBE job_grades;

SELECT e.last_name, e.job_id, d.department_name, e.salary, j.grade_level
FROM employees e, departments d, job_grades j
WHERE e.department_id = d.department_id
AND e.salary BETWEEN j.lowest_sal AND j.highest_sal;

SELECT last_name, hire_date
FROM employees
WHERE hire_date > (SELECT hire_date FROM employees WHERE last_name = 'Davies');

-- lab_f_09.sql
SELECT e.last_name, e.hire_date, m.last_name, m.hire_date
FROM employees e, employees m
WHERE e.manager_id = m.employee_id
AND e.hire_date < m.hire_date;


SPOOL OFF
EXIT

SPOOL OFF
