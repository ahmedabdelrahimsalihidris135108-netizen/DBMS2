--5. Parameterised Cursor


-- display department-wise employee salary and calculate total salary of each department using a parameterised cursor.
set serveroutput on


DECLARE
   CURSOR emp_cur(p_dept NUMBER) IS
   SELECT ename, salary
   FROM emp
   WHERE deptno = p_dept;

   v_total NUMBER := 0;

BEGIN
   FOR d IN (SELECT DISTINCT deptno FROM emp)
   LOOP
      v_total := 0;

      DBMS_OUTPUT.PUT_LINE('Department: ' || d.deptno);

      FOR e IN emp_cur(d.deptno)
      LOOP
         DBMS_OUTPUT.PUT_LINE('Employee: ' || e.ename ||
                              ' Salary: ' || e.salary);

         v_total := v_total + e.salary;
      END LOOP;

      DBMS_OUTPUT.PUT_LINE('Total Salary = ' || v_total);
   END LOOP;
END;
/