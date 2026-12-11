---sub Query
select * from emp;
select avg(salary) from emp;
select * from emp where salary > (select avg(salary) from emp);
select distinct salary from  emp order by salary desc limit 1 offset 1;
select max(salary) from emp where salary<(select max(salary) from emp);

select * from emp where salary=(select max(salary) from emp where salary<(select max(salary) from emp));

--store procedure
--we store the query and call while using another query like function

create table stu(stu_id int,stu_name varchar(20),dept_id int);

create or replace Procedure
add_stu(p_id int,
p_name varchar(20),
pd_id int )
language plpgsql as $$
begin 
insert into stu(stu_id,stu_name,dept_id) values(p_id,p_name,pd_id);
raise notice 'Student Added Succesfully';
end
$$;

call add_stu(1,'Jhon',101);

select * from stu;
