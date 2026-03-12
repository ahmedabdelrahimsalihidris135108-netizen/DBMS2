--3. Explicit Cursor using %ROWCOUNT


-- display the name, department and salary of the first five employees with the highest salary.

set serveroutput on
DECLARE
   CURSOR c_emp IS
   SELECT ename, deptno, salary
   FROM emp
   ORDER BY salary DESC;

   v_name emp.ename%TYPE;
   v_dept emp.deptno%TYPE;
   v_salary emp.salary%TYPE;

BEGIN
   OPEN c_emp;

   LOOP
      FETCH c_emp INTO v_name, v_dept, v_salary;

      EXIT WHEN c_emp%ROWCOUNT > 5 OR c_emp%NOTFOUND;

      DBMS_OUTPUT.PUT_LINE('Name: ' || v_name ||
                           ' Dept: ' || v_dept ||
                           ' Salary: ' || v_salary);
   END LOOP;

   CLOSE c_emp;
END;
/