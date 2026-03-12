--2. Explicit Cursor using %ISOPEN and %NOTFOUND


--Raise the salary of employees in department 20 by 5% and store the updated information in the emp_update table.
set serveroutput on
 DECLARE
CURSOR c_emp IS
SELECT ename, deptno, salary
FROM emp
ORDER BY salary DESC;

v_name emp.ename%TYPE;
v_dept emp.deptno%TYPE;
v_sal  emp.salary%TYPE;

BEGIN
OPEN c_emp;

LOOP
FETCH c_emp INTO v_name, v_dept, v_sal;

EXIT WHEN c_emp%ROWCOUNT > 5 OR c_emp%NOTFOUND;

DBMS_OUTPUT.PUT_LINE('Name: ' || v_name ||
                     ' Dept: ' || v_dept ||
                     ' Salary: ' || v_sal);

END LOOP;

CLOSE c_emp;
END;
/