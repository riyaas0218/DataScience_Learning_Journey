

CREATE TABLE locations (
    location_id INT PRIMARY KEY,
    location_name VARCHAR(50),
    city VARCHAR(50),
    country VARCHAR(50)
);

CREATE TABLE dept (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50),
    location_id INT,
    FOREIGN KEY (location_id) REFERENCES locations(location_id)
);

CREATE TABLE project (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100),
    budget DECIMAL(12,2)
);

CREATE TABLE emp (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    salary DECIMAL(10,2),
    dept_id INT,
    project_id INT,
    FOREIGN KEY (dept_id) REFERENCES dept(dept_id),
    FOREIGN KEY (project_id) REFERENCES project(project_id)
);

select * from locations;
select * from emp;
select * from dept;
select * from project;

INSERT INTO locations VALUES
(1, 'Chennai Office', 'Chennai', 'India'),
(2, 'Bangalore Office', 'Bangalore', 'India'),
(3, 'Hyderabad Office', 'Hyderabad', 'India'),
(4, 'Mumbai Office', 'Mumbai', 'India'),
(5, 'London Office', 'London', 'UK');


INSERT INTO dept VALUES
(101, 'HR', 1),
(102, 'IT', 2),
(103, 'Finance', 3),
(104, 'Marketing', 4),
(105, 'Research', 5);


INSERT INTO project VALUES
(201, 'Website Development', 500000),
(202, 'AI Chatbot', 800000),
(203, 'Data Analytics', 400000),
(204, 'Payroll System', 300000),
(205, 'Mobile Application', 600000);


INSERT INTO emp VALUES
(1, 'Arun', 45000, 101, 204),
(2, 'Bala', 60000, 102, 201),
(3, 'Charan', 65000, 102, 202),
(4, 'David', 50000, 103, 203),
(5, 'Ezhil', 40000, 101, 204),
(6, 'Farhan', 70000, 104, 205),
(7, 'Gokul', 55000, 103, 203),
(8, 'Hari', 75000, 102, 202),
(9, 'Irfan', 48000, NULL, 201),
(10, 'John', 52000, 104, NULL);


 --  Joins   
 --connect two are more table called joins
 --inner join
 --left join
 --Right join
 -- full outer join
 --cross join


 --inner join
 select emp_id,emp_name,dept_name from emp inner join dept  on emp.dept_id = dept.dept_id;
 --left join
  select emp_id,emp_name,dept_name from emp left join dept  on emp.dept_id = dept.dept_id;
  --right join
   select emp_id,emp_name,dept_name from emp right join dept  on emp.dept_id = dept.dept_id;
  --full outer join
   select emp_id,emp_name,dept_name from emp full outer join dept  on emp.dept_id = dept.dept_id;

   --Four table connection
  select * from emp;
SELECT
    e.emp_id,
    e.emp_name,
    d.dept_name,
    d.dept_id,
    l.location_name,
    l.location_id,
    p.project_id,
    p.project_name
FROM emp e
INNER JOIN dept d
    ON e.dept_id = d.dept_id
INNER JOIN project p
    ON e.project_id = p.project_id
INNER JOIN locations l
    ON d.location_id = l.location_id;













select * from emp;
select * from project;
select * from dept;
select * from locations;













    






 