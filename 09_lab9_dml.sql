SET ECHO ON
SET FEEDBACK ON
SET LINESIZE 200
SET PAGESIZE 100
SET DEFINE OFF
SPOOL "C:\Users\Nehal Sahu\Desktop\labs\09_lab9_dml_output.txt"

PROMPT ===================== LAB 9: Manipulating Data (DML) =====================

-- lab_09_01.sql
CREATE TABLE my_employee (
  id         NUMBER(4)     NOT NULL,
  last_name  VARCHAR2(25),
  first_name VARCHAR2(25),
  userid     VARCHAR2(8),
  salary     NUMBER(9,2)
);

DESCRIBE my_employee;

-- First row, no column list
INSERT INTO my_employee VALUES (1,'Patel','Ralph','rpatel',895);

-- Second row, explicit columns
INSERT INTO my_employee (id, last_name, first_name, userid, salary)
VALUES (2,'Dancs','Betty','bdancs',860);

SELECT * FROM my_employee;

-- lab_09_06.sql equivalent - inserting rows 3 and 4 with literal values (no prompt)
INSERT INTO my_employee (id, last_name, first_name, userid, salary)
VALUES (3, 'Biri', 'Ben', 'bbiri', 1100);

INSERT INTO my_employee (id, last_name, first_name, userid, salary)
VALUES (4, 'Newman', 'Chad', 'cnewman', 750);

COMMIT;

UPDATE my_employee SET last_name = 'Drexler' WHERE id = 3;
UPDATE my_employee SET salary = 1000 WHERE salary < 900;

SELECT * FROM my_employee;

DELETE FROM my_employee WHERE last_name = 'Dancs';

SELECT * FROM my_employee;

COMMIT;

-- Row 5 (same reusable insert pattern, next literal row)
INSERT INTO my_employee (id, last_name, first_name, userid, salary)
VALUES (5, 'Ropeburn', 'Audrey', 'aropebur', 1550);

SAVEPOINT before_delete;
DELETE FROM my_employee;
SELECT * FROM my_employee;      -- should be empty
ROLLBACK TO before_delete;
SELECT * FROM my_employee;      -- row restored
COMMIT;

-- lab_09_24.sql equivalent - auto-generated userid, literal values (no prompt)
INSERT INTO my_employee (id, last_name, first_name, userid, salary)
VALUES (6, 'Anthony', 'Mark',
        LOWER(SUBSTR('Mark',1,1) || SUBSTR('Anthony',1,7)), 1230);

SELECT * FROM my_employee WHERE id = 6;



SPOOL OFF
