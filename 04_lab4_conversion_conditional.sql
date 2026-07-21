SET ECHO ON
SET FEEDBACK ON
SET LINESIZE 200
SET PAGESIZE 100
SET DEFINE OFF
SPOOL "C:\Users\Nehal Sahu\Desktop\labs\04_lab4_conversion_conditional_output.txt"

PROMPT ===================== LAB 4: Conversion & Conditional Expressions =====================

SELECT last_name || ' earns $' || TO_CHAR(salary,'999,999.00') ||
       ' monthly but wants $' || TO_CHAR(salary*3,'999,999.00') || '.' AS "Dream Salaries"
FROM employees;

SELECT last_name, hire_date,
       TO_CHAR(NEXT_DAY(ADD_MONTHS(hire_date,6),'MONDAY'),
       'fmDay, "the" Ddspth "of" Month, YYYY') AS REVIEW
FROM employees;

SELECT last_name, hire_date, TO_CHAR(hire_date,'DAY') AS DAY
FROM employees
ORDER BY TO_CHAR(hire_date,'D');

SELECT last_name, NVL(TO_CHAR(commission_pct),'No Commission') AS COMM
FROM employees;

-- DECODE version
SELECT job_id,
       DECODE(job_id,'AD_PRES','A','ST_MAN','B','IT_PROG','C',
                      'SA_REP','D','ST_CLERK','E','0') AS GRADE
FROM employees;

-- CASE version
SELECT job_id,
       CASE job_id
            WHEN 'AD_PRES' THEN 'A'
            WHEN 'ST_MAN'  THEN 'B'
            WHEN 'IT_PROG' THEN 'C'
            WHEN 'SA_REP'  THEN 'D'
            WHEN 'ST_CLERK' THEN 'E'
            ELSE '0'
       END AS GRADE
FROM employees;



SPOOL OFF
