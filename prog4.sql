--1. Implicit Cursor using SQL%ROWCOUNT


--Raise the basic salary of employees working in department 10 by 10% and display a message based on the existence of records using an implicit cursor.
set serveroutput on
BEGIN
   UPDATE emp
   SET salary = salary + (salary * 0.10)
   WHERE deptno = 10;

   IF SQL%ROWCOUNT > 0 THEN
      DBMS_OUTPUT.PUT_LINE(SQL%ROWCOUNT || ' Employees salary updated.');
   ELSE
      DBMS_OUTPUT.PUT_LINE('No employees found in department 10');
   END IF;
END;
/
