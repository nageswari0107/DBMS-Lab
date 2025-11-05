use ub;
select * from mysql.user;
CREATE USER 'amrutha'@'padala' IDENTIFIED BY 'StrongPassword';
GRANT SELECT, INSERT ON dcl.*  TO 'amrutha'@'padala';
select * from students;
GRANT ALL PRIVILEGES 
ON *.* 
TO 'amrutha'@'padala';
REVOKE INSERT 
ON DCL.* FROM 'amrutha'@'padala';
REVOKE ALL PRIVILEGES
ON dcl.student;
FROM 'amrutha'@'padala';
SHOW GRANTS FOR 'amrutha'@'padala';
DROP USER 'amrutha'@'padala';
FLUSH PRIVILEGES;
create table TCL(ID INT,NAME VARCHAR(30),PAYMENT INT);
SELECT * FROM TCL;
START transaction;
insert into TCL VALUES(64,'AMRUTHA',100000);
COMMIT;
START transaction;
insert into TCL VALUES(64,'AMRUTHA',0);
rollback;
START transaction;
insert into TCL VALUES(64,'AMRUTHA',1222);
savepoint A;
insert into TCL VALUES(64,'AMRUTHA',23444);
savepoint B;
insert into TCL VALUES(64,'AMRUTHA',0);
savepoint C;
rollback to B;
COMMIT;

