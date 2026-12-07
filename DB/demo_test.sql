select * from emp1;
--find the second highest salary
select max(salary) from emp1;
select distinct salary from emp1 order by salary desc offset 1 limit 1;
select max(salary) from emp1 where salary< (select max(salary) from emp1);
--find total number of employee in chennai;
select count(*) from emp1 where city='Chennai';

--find avg salary of IT employee

select avg(salary) from emp1 where dept='IT';

--dis emp name in Upper case whose salary is above 40k;

select upper(empname) from emp1 where salary>=50000;

--display three char of employee name work in IT department

select substring(empname from 1 for 3) from emp1 where dept='IT';
select left(empname,3) from emp1 where dept='IT';

--display emp who join after 2023

select * from employee where date_of_join >'2023-05-01';

--display empname and joining years;
select empname,extract(year from date_of_join) as join_year from employee;