SET ECHO ON
SET FEEDBACK ON
SET LINESIZE 200
SET PAGESIZE 100
SET DEFINE OFF
SPOOL "C:\Users\Nehal Sahu\Desktop\labs\10_lab10_ddl_tables_output.txt"

PROMPT ===================== LAB 10: DDL - Creating and Managing Tables =====================

-- lab_10_01.sql
CREATE TABLE dept (
  id   NUMBER(7)   NOT NULL PRIMARY KEY,
  name VARCHAR2(25)
);

INSERT INTO dept (id, name)
SELECT department_id, department_name FROM departments;

SELECT * FROM dept;

-- lab_10_03.sql
CREATE TABLE emp (
  id         NUMBER(7),
  last_name  VARCHAR2(25),
  first_name VARCHAR2(25),
  dept_id    NUMBER(7),
  CONSTRAINT emp_dept_fk FOREIGN KEY (dept_id) REFERENCES dept(id)
);

DESCRIBE emp;

-- EMPLOYEES2 table
CREATE TABLE employees2 AS
SELECT employee_id AS id, first_name, last_name, salary, department_id AS dept_id
FROM employees;

ALTER TABLE employees2 READ ONLY;

-- This insert is expected to FAIL (ORA-12081) because table is read-only
INSERT INTO employees2 VALUES (34,'Marcie','Grant',5678,10);

ALTER TABLE employees2 READ WRITE;

-- This insert should now succeed
INSERT INTO employees2 VALUES (34,'Marcie','Grant',5678,10);

DROP TABLE employees2;



SPOOL OFF
