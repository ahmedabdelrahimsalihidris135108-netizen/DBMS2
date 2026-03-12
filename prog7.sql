--4. Cursor FOR Loop


-- display the names and salaries of the top three highest-paid employees.

set serveroutput on
DECLARE
   CURSOR c_emp IS
   SELECT ename, salary
   FROM emp
   ORDER BY salary DESC;

   v_count NUMBER := 0;

BEGIN
   FOR rec IN c_emp LOOP
      v_count := v_count + 1;

      EXIT WHEN v_count > 3;

      DBMS_OUTPUT.PUT_LINE('Name: ' || rec.ename ||
                           ' Salary: ' || rec.salary);
   END LOOP;
END;
/
