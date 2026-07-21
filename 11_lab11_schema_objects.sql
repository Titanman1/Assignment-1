SET ECHO ON
SET FEEDBACK ON
SET LINESIZE 200
SET PAGESIZE 100
SET DEFINE OFF
SPOOL "C:\Users\Nehal Sahu\Desktop\labs\11_lab11_schema_objects_output.txt"

PROMPT ===================== LAB 11: Other Schema Objects =====================

CREATE VIEW employees_vu AS
SELECT employee_id, last_name AS employee, department_id
FROM employees;

SELECT * FROM employees_vu;

SELECT employee, department_id FROM employees_vu;

CREATE OR REPLACE VIEW dept50 (empno, employee, deptno) AS
SELECT employee_id, last_name, department_id
FROM employees
WHERE department_id = 50
WITH CHECK OPTION;

DESCRIBE dept50;
SELECT * FROM dept50;

-- This update is expected to FAIL because of WITH CHECK OPTION
UPDATE dept50 SET deptno = 80 WHERE employee = 'Matos';

CREATE SEQUENCE dept_id_seq
START WITH 200
INCREMENT BY 10
MAXVALUE 1000;

-- lab_11_08.sql
INSERT INTO dept (id, name) VALUES (dept_id_seq.NEXTVAL, 'Education');
INSERT INTO dept (id, name) VALUES (dept_id_seq.NEXTVAL, 'Administration');
SELECT * FROM dept;

CREATE INDEX dept_name_idx ON dept(name);

CREATE SYNONYM emp_syn FOR employees;



SPOOL OFF
