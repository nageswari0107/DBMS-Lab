use ub;
select * from employeess;
select distinct name from employeess;
create view amrutha as
select emp_id,name from employeess;
drop view amrutha;
select * from amrutha;
select * from departments;
create or replace view amrutha as
select employeess.name,departments.dept_id from employeess,departments;
select * from amrutha;