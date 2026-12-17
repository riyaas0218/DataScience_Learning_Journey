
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


create or replace procedure
altercolum(p_id int ,p_name varchar(20) , pd_id int )
language plpgsql as $$
be


select * from stu;











--Trigger

select * from stu;
create table stu_info(info_id serial primary key,stu_name varchar(20),action varchar(20),info_time timestamp);

select * from stu_info;

-- Trigger Function
CREATE OR REPLACE FUNCTION student_insert()
RETURNS TRIGGER AS $$
BEGIN

    INSERT INTO stu_info(stu_name, action, info_time)
    VALUES (
        NEW.stu_name,
        'data inserted',
        CURRENT_TIMESTAMP
    );

    RETURN NEW;

END;
$$ LANGUAGE plpgsql;
-- create Trigger
create trigger stu_after_insert
after insert on stu
for each row
execute function student_insert();


select * from stu_info;
insert into stu values(4,'Riyas',10);


