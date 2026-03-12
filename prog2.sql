Delete records from result where per <=50 using implicit cursor

set serveroutput on
begin
	delete from result where per <=50;
	if SQL%ISOPEN then
	dbms_output.put_line('cursor open.');
	end if;

	if SQL%NOTFOUND then
	dbms_output.put_line('no active data set in cursor.');
	else
	dbms_output.put_line('record deleted..'||SQL%ROWCOUNT);
	end if;
	end;
	/