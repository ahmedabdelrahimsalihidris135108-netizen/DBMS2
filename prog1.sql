-- program to update salary by 10% who are working in department on 10 with implicit cursor

set serveroutput on

begin
      UPDATE EMP SET SALARY=SALARY+(SALARY *0.10) WHERE DEPTNO=10;
	if SQL%NOTFOUND then
	dbms_output.put_line('no active data set in cursor.');
	else
	dbms_output.put_line('salary updated..'||SQL%ROWCOUNT);
	end if;
end;
/