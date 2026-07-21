-- ============================================================
-- Oracle Database 11g: SQL Fundamentals I - Complete Lab Script
-- Run this whole file with SQL*Plus (see instructions) or
-- open in SQL Developer and run as a script (F5) to spool
-- every statement + its output into one file.
-- ============================================================

SET ECHO ON
SET FEEDBACK ON
SET LINESIZE 200
SET PAGESIZE 100
SET DEFINE OFF
SPOOL "C:\Users\Nehal Sahu\Desktop\labs\all_output.txt"

PROMPT ===================== CLEANUP (safe to ignore "does not exist" here) =====================
-- Drops leftover objects from a previous run of this script so it can be re-run cleanly.
-- These errors are EXPECTED and harmless on the very first run.

BEGIN EXECUTE IMMEDIATE 'DROP TABLE my_employee'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE emp'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE dept'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE employees2'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP VIEW employees_vu'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP VIEW dept50'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP SEQUENCE dept_id_seq'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP SYNONYM emp_syn'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE job_grades'; EXCEPTION WHEN OTHERS THEN NULL; END;
/

-- job_grades doesn't exist in this database, so create it with the standard sample data
CREATE TABLE job_grades (
  grade_level VARCHAR2(3),
  lowest_sal  NUMBER,
  highest_sal NUMBER
);
INSERT INTO job_grades VALUES ('A', 1000, 2999);
INSERT INTO job_grades VALUES ('B', 3000, 5999);
INSERT INTO job_grades VALUES ('C', 6000, 9999);
INSERT INTO job_grades VALUES ('D', 10000, 14999);
INSERT INTO job_grades VALUES ('E', 15000, 24999);
INSERT INTO job_grades VALUES ('F', 25000, 40000);
COMMIT;

SPOOL OFF
