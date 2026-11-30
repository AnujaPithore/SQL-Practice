-- ---------------------------------------- Day 2 ----------------------------------------------------------

-- Single line Comment
-- create a database
# single line comment                                                                                                                    
/* 
Multi
Line Comment
*/
create database excelr;
create schema excelr1;

create database `excelr data`;
Use `excelr data`;
use excelr;
use sakila;
-- select * from actor;

create table student
(
sid int,
sname char(40),
age int,
course char(20)
);

select * from student;
desc student;

create table `student data`
(
`s id` int,
`s name` char(40),
age int,
course char(20)
);
select * from `student data`;

insert into student
values
(1,"Amar",28,"Mysql");

insert into student
values
(2,"Punam",26,"Mysql"),
(3,"Shivam",28,"Excel"),
(4,"Kunam",26,"Tableau"),
(5,"Priti",29,"Power Bi");

select * from student;

-- -------------------------------------------- Day 3 ----------------------------------------------------------
-- Create a employee table along with Emp_id, E_name, Age, Salary, mob_no,Gender, DOB, DOJ

create table employee
(
emp_id int ,
E_name varchar(50),
age tinyint,
salary decimal(10,4),
mob_no char(10),
Gender Enum ("Male","Female"),
DOB date,
DOJ Datetime
);
desc employee;
show tables;
show databases;

insert into employee
values
(1,"Akash",30,56890.789,9876789456,"Male","1995-06-09","2023-04-10 10:20:30");

select * from employee;

select emp_id, e_name, age, salary from employee;

create table t1
( 
year_Col year 
);

insert into t1
values
(2020),
(90),
(23),
(70),
(67);
select * from t1;

/*
Q.1)
1) Create database Emp info
2) create table Employee and add columns Emp id, Emp name, age, Salary)
3) Insert the 5 records in Employee table
4) Display all the information from table

Q.2) 
1) Create table department and add column dept id , dept name and use size 50
2) Insert 10 records
3) Display all the table with values

Q.3) Create a patients table and add the column
 Pid, Pname, DOB, DOA datetime, Gender, fees, contactNo
Insert 5 records into patients table
Display the table
*/

-- -------------------------------------------- Day 4 ----------------------------------------------------------

select * from employee;

insert into employee
 (emp_id,E_name,Age)
values
(1,"Meera",35);

create table student_info
(
sid int unique not null,
sname varchar(40) not null,
age tinyint check(age>18) ,
course varchar(50) default "NA",
fees decimal(20,5) default 0
);
select * from student_info;

insert into student_info
values
(1,"A",23,"Mysql",5000);

insert into student_info
values
(2,"A",17,"Mysql",5000);

insert into student_info
(Sid,sname,age)
values
(3,"B",34);

insert into student_info
(Sid,sname)
values
(4,"C");

insert into student_info
(Sid,sname,age)
values
(5,"D",null);

insert into student_info
(Sid,sname,age)
values
(6,null,null);  -- Not working

insert into student_info
(Sid,sname,age)
values
(Null,"E",45);

insert into student_info
(Sid,sname,age)
values
(Null,"F",45);

insert into student_info
(sname,age)
values
("7",45);

select * from student_info;

desc student_info;

drop table if exists s1;
create table s1
(
sid int primary key auto_increment,
sname varchar(30)
);

insert into s1
(sname)
values
("A");

insert into s1
(sname)
values
("B"),("C"),("D");

insert into s1
values
(1001,"E");

insert into s1
(sname)
values
("B"),("C"),("D");

select * from s1;

/*
Q.1) Create a table employees and add 
EMP_ID it should not be duplicate and not null and it should be auto increment,
EMPNAME should not be null ,
AGE will be greater than 21,
DOB should not be null ,
DOJ default date will be 2025-02-10,
SALARY should be greater than 25000,
DOE it should be > doj
*/

create table emp
(
emp_id int primary key auto_increment,
emp_name varchar(40) not null,
age tinyint check(age>21),
DOB date not null,
DOJ date default "2025-02-10",
salary decimal(20,5) check(salary>25000),
DOE date,
check(DOE>DOJ)
);

-- method 1
insert into emp 
values
(1001,"Priyanka",23,"2002-09-09","2024-09-09",26000,"2025-02-02");

-- method 2
insert into emp 
values
(1002,"Shital",28,"1997-03-09","2024-09-09",26000,"2025-02-02"),
(1003,"Kunal",26,"1998-02-09","2024-09-09",27000,"2025-02-02"),
(1004,"Gunjan",29,"1995-10-03","2024-09-09",56000,"2025-02-02");

-- method 3
insert into emp 
(emp_name,age,DOB)
values
("Shital",28,"1997-03-09"),
("Kunal",26,"1998-02-09"),
("Gunjan",29,"1995-10-03");

select * from emp;

-- Parent Table
create table dept
(
dept_id int primary key auto_increment,
d_name varchar(30) 
);

-- Child Table
-- drop table emp2;
create table emp2
(
emp_id int primary key auto_increment,
ename varchar(30) not null,
d_id int ,
constraint d_id foreign key(d_id) references dept(dept_id) 
);

-- drop table dept;
insert into dept
values
(101,"IT"),
(102,"Admin"),
(103,"Sales"),
(104,"HR");

insert into emp2
(ename,d_id)
values
("Dhiraj",101),
("Sunil",102),
("Sagar",101),
("Prakash",102);

insert into emp2
(ename,d_id)
values
("shrija",null);

select * from dept;
select * from emp2;

-- create a country table with country id and country name
-- create a city table with city id , country id city name use proper constraints and foreign key

-- --------------------------------------- Day 5 ---------------------------------------------

create table country
(
country_id int primary key auto_increment,
country_name varchar(30)
);

create table city
(
city_id int primary key auto_increment,
city_name varchar(30),
countryid int,
constraint countryid foreign key(countryid) references country(country_id)
);

insert into country
values
(1,"India"),
(2,"Japan");

insert into city
values
(1,"Pune",1);

select * from country;
select * from city;

-- SQL Commands
-- DDL 
-- 1. Create - create database and tables
create database test;
use test;

create table emp
(
emp_id int,
emp_name varchar(30),
age tinyint
);

insert into emp
values
(1,"Sunil",29),
(2,"Akash",30);

select * from emp;

-- 2. Drop  Will drop database and tables with structure and all data
drop database if exists test;
drop table  if exists emp;

-- 3. Truncate
truncate table emp;   -- Will remove all data from table

-- 4. Rename  -- Will change the name of table
rename table emp to employee;
-- rename table employee to emp;

-- 5. Alter - 
desc employee;
select * from employee;

-- add 2 columns in employee salary and address
-- Add columns
alter table employee
add column salary decimal(20,4) default 0,
add column address varchar(50) ;

alter table employee
add column mobile_no char(10) after age;

-- Modify Column
alter table employee
modify column emp_name char(50);

desc employee;

alter table employee
modify column emp_id int auto_increment primary key ;

alter table employee
drop  primary key ;

alter table employee
add constraint  primary key auto_increment(emp_id) ;

desc employee;

/* alter table employee
add constraint primary key(emp_id);
*/

alter table employee
add constraint unique(mobile_no);

alter table employee
modify column mobile_no char(10) after emp_name,
modify address varchar(40) first;

-- Change/Rename

alter table employee
rename column emp_id to e_id;

alter table employee
change column e_id emp_id tinyint;

desc employee;

-- Drop Column
alter table employee
drop column address,
drop mobile_no;

select * from employee;

-- Add 2 columns aadhar card with proper default values and DOB with proper data types and constraint
-- Add primary key to emp_id
-- modify emp_name datatype into varchar(50),
-- drop aadhar card column 
-- change the name of emp_name to e_name 

alter table employee
add column aadhar_card char(12) default "NA",
add dob date not null;

alter table employee
add constraint primary key(emp_id);

alter table employee
drop primary key;

alter table employee
modify column emp_name varchar(50);

alter table employee
drop column aadhar_card;

alter table employee
rename column emp_name to e_name;

-- DML (Data Manupulation Language)
-- Insert
drop table emp;
create table emp
(
emp_id int primary key auto_increment,
emp_name varchar(30),
age tinyint,
salary decimal(20,5) default 0
);

insert into emp
values
(1,"Shrija",32,30000);

insert into emp
values
(2,"Kunal",34,50000),
(3,"Vishal",34,60000);

insert into emp
(emp_name,age)
values
("Shreya",28),
("punam",34);

insert into emp
(emp_name)
values
("Shivam");

select * from emp;
desc employee;

-- ----------------------------------- Day 6 -----------------------------------
-- Update
-- Where Clause
-- =,<,<=,>,>=,!=,<>,IN,NOT,Between,AND,OR
use practice;
select * from myemp;

-- Display the emp information whose dept id = 90
select * from myemp
where dep_id = 90;

-- Display the emp information whos salary > 20000

select * from myemp
where salary >=20000;

-- Display the emp information whos hire date year < 1986

select * from myemp
where year(hire_date) <1986;

-- Display the emp information who are not belonging from mgr_id 100

select * from myemp
where mgr_id != 101;

select * from myemp
where mgr_id <> 101;

-- Display the name of emp who are belonging from dept id 10,90,30,60,50
select first_name, last_name,dep_id from myemp
where dep_id IN(10,90,30,60,50);

select first_name, last_name,dep_id from myemp
where dep_id = 10 or dep_id = 90 or dep_id = 30 or dep_id = 60 or dep_id = 50 ;

-- Display the emp information whos salary > 10000 and they are belonging from 90 department
select * from myemp
where salary>10000 and dep_id=90;

select * from myemp
where salary>10000 or dep_id=50;

-- Display emp info whos salary between 10000 to 20000
select * from myemp
where salary between 10000 and 20000;

select * from myemp
where salary not between 10000 and 20000;

-- display emp info who are not from 10,20,50,60 dept_id
select * from myemp
where dep_id not In(10,20,50,60);

select * from myemp;

select 2+2;
select 2=2;
select 2!=2;
select 2 != 0;
select 2>2;
select 2>=2;
select 2 = null;
select null=null;
select null>=2;
select 2 is null;
select null is null;

use excelr;
select * from emp;

SET SQL_SAFE_UPDATES = 0 ;

update emp
set age = 30
where emp_id = 1003;

update emp
set emp_name = "Priya"
where emp_id =  1005;

select * from emp;

update emp
set salary = 30000
where salary is null;

update emp
set age = null
where emp_id = 1007;

update emp
set DOE = "2026-09-08"
where DOE is Null;

select * from emp;

-- Delete 
select * from emp;

delete from emp; -- All data will remove
delete from emp
where emp_id IN(1001,1002,1004);

create table t11
( 
id int primary key auto_increment,
name char(20)
);

insert into t11
(name)
values
("A"),("B"),("C");

select * from t11;

truncate t11;
delete from t11;

-- DCL 
-- 1. Grant  - To give the permission
-- 2. Revoke  - To take the permission Back

-- TCL - Mainly used for DML commands only
-- Rollback
select * from t11;
insert into t11
(name)
values
("A");

start transaction; -- auto - commited mode will off

insert into t11
(name)
values
("B");

insert into t11
(name)
values
("C");

insert into t11
(name)
values
("D");
rollback; -- Auto-commited mode will on

insert into t11
(name)
values
("B");
rollback;  -- will not work

-- savepoint
select * from t11;
start transaction;
savepoint s1;
insert into t11
(name)
values
("B");

savepoint s2;
insert into t11
(name)
values
("C");

savepoint s3;
insert into t11
(name)
values
("D");

rollback to s3;  -- D will undo
rollback to s2;  -- C will undo

rollback;  -- all will undo

start transaction;

-- Commit
select * from t11;

update t11
set name = "A";

rollback;

commit; -- Auto-commit mode will on after commit we cant use rollback and savepoint.

start transaction;
select * from t11;
delete from t11;
rollback;
select * from t11;

-- create a table test with id and name column
-- start the transcation and then use savepoint
-- insert 5 records 
-- update id in 6 where id = 5
-- delete all the record 
-- rollback last step

-- ----------------------------------- Day 7 -----------------------------------------------
-- On Delete Cascade/On Update Cascade - 
-- If we want to Delete/Update the records from parent table then child table record will be 
-- also deleted or Updated

drop table country;
drop table city;
create table country
(
country_id int primary key auto_increment,
country_name varchar(30)
);

create table city
(
city_id int primary key auto_increment,
city_name varchar(30),
countryid int,
constraint countryid foreign key(countryid) references country(country_id) 
on delete cascade on update cascade
);

insert into country
values
(1,"India"),
(2,"Japan");

insert into city
values
(1,"Pune",1);

insert into city
values
(2,"Mumbai",1),
(3, "Kolkata",2);

select * from country;
select * from city;


update country
set country_id = 3
where country_id = 2;

delete from country
where country_id = 1;

-- Alias
use practice;
select * from myemp;

select 2+2 as Addition,
2*2 'Mul cal';

SELECT 
    emp_id AS E_id, first_name AS F_name, Last_name L_name
FROM
    myemp;


SELECT 
    *, salary + 1000 Incentive
FROM
    myemp;

-- calculate DA 5% of basic Salary, HRA 10% of Basic Salary, Bonus = 2000 calculate the net salary

select * ,
(salary * 0.05) DA,
(Salary * 0.1) HRA,
Salary+(salary * 0.05)+(Salary * 0.1) + 2000 'Net Salary'
from myemp;

-- Order By    ASC , DESC
 select * from myemp
 order by salary desc;

 select * from myemp
 order by salary asc;
 
 select * from myemp
 order by first_name desc;
 
 select * from myemp
 order by hire_date desc;

select  mgr_id, dep_id
from myemp
order by mgr_id , dep_id desc;

-- display the salary in descending order and mgr_id in Asc order from myemp table
select * from myemp
order by salary desc, mgr_id ASC;

-- Limit 

select * from myemp
limit 5;  -- will display 5th row

select * from myemp
limit 1,1;   -- 2 row

select * from myemp
limit 3,1;  -- 4 th row

select * from myemp
limit 1,2;  -- 2, 3 row

select * from myemp
order by salary desc
limit 1;

select * from myemp
order by salary desc
limit 1,1;

select * from myemp
order by salary 
limit 1;

-- Display the 5 employees whos getting highest salary
select * from myemp
order by salary desc
limit 5;

-- Display the 5th row
select * from myemp
limit 4,1;

-- Display the 7 and 8 th row
select * from myemp
limit 6,2;

-- Distinct
-- Display Unique Dept_id in myemp Table
select distinct dep_id 
from myemp
order by dep_id ;

-- Display Unique Records
select distinct * from myemp;

select distinct dep_id,mgr_id from myemp
order by dep_id ;

-- Like Keyword
-- %
-- Name starts with A
select * from myemp
where first_name like "A%";

-- Name Ends With A
select * from myemp
where first_name like "%A";

-- Name Contains with AL
select * from myemp
where first_name like "%Al%";
-- _
select * from myemp
where first_name like "A__M";

select * from myemp
where first_name like "L_S_";

select * from myemp
where first_name like "__M__";

-- ACID Properties
-- A - Automicity
-- C - Consitency
-- I - Isolation
-- D - Durability

-- --------------------------------- Day 8 ----------------------------------------
-- Group By
select * from myemp;

select 
sum(salary) Total_Salary,
Max(Salary) Maximum_salary,
Min(salary) Minimum_Salary,
Avg(salary) Average_Salary,
Count(Salary) Total_Employees,
variance(Salary) Variance_Salary,
stddev(salary) Standard_Dev
 from myemp;

-- Department wise total salary
select dep_id, sum(salary) 'Total Salary'
from myemp
group by dep_id
order by dep_id;

-- Mgr wise total salary
select mgr_id,sum(salary) 'Total Salary'
from myemp
group by mgr_id
order by mgr_id;

-- Dep wise mgr wise total salary

select dep_id, mgr_id,sum(salary) 'Total Salary'
from myemp
group by dep_id,mgr_id
order by dep_id ;

select dep_id, mgr_id,sum(salary) 'Total Salary'
from myemp
group by dep_id
order by dep_id ;

-- Display the total employees working under each manager
select mgr_id,count(emp_id)
from myemp
group by mgr_id;

-- Display the maximum salary in each department
select dep_id,max(salary)
from myemp
group by dep_id;

-- Display the department which is getting lowest salary
select dep_id,min(salary)
from myemp
group by dep_id
order by min(salary)
limit 1;

select dep_id,sum(salary)
from myemp
group by dep_id
order by sum(salary)
limit 1;

-- Display the dep wise mgr wise avg salary

select dep_id,mgr_id,avg(salary)
from myemp
group by dep_id,mgr_id
order by dep_id;

-- Display the total salary where dep_id = 90
select dep_id,sum(salary)
from myemp
where dep_id = 90
group by dep_id;

-- Display the total salary where dep_id = 90,10,30,60
select dep_id,sum(salary)
from myemp
where dep_id IN(90,10,30,60)
group by dep_id;

-- Display that dep total salary only which Total salary is >10000 where mgr_id 100,
-- dep_id 10,20,50,90
select dep_id,sum(salary)
from myemp
where mgr_id = 100
group by dep_id
having sum(salary)>10000 and dep_id IN (10,20,50,80,90); 
/*select
from
where
group by
having
order by
limit
*/

select * from myemp;

-- display the mgr wise total salary whos salary >5000 and dep_id = 90,80

select mgr_id , salary,sum(salary)
from myemp
where  dep_id IN(90,80)
group by mgr_id,salary
having salary >5000;

select distinct dep_id, sum(salary) from myemp;

select dep_id , sum(salary)
from 
myemp
group by dep_id;

--  Joins
-- Joins
-- Inner Join       - will display the matching values records only from both the columns
-- Left Join        - will display all records from left table but only matching records from right table
-- Right Join       - will display all records from right table but only matching records from left table
-- Full Outer Join  - will display all records from both table if its matching or not matching
-- Cross Join
-- Self Join

create database joins;
use joins;

select * from employee;
select * from department;
-- Inner join

select * from employee
inner join department
on employee.dept_id = department.dept_id;

select * from employee
left join department
on employee.dept_id = department.dept_id;

select * from employee
right join department
on employee.dept_id = department.dept_id;

-- display emp_id,emp_name, dept_id, dept_name
select e.emp_id,e.emp_name,e.dept_id,d.dept_name
from employee e
join department d
on e.dept_id = d.dept_id;

select e.emp_id,e.emp_name,e.dept_id,d.dept_name
from employee e
left join department d
on e.dept_id = d.dept_id;

select e.emp_id,e.emp_name,e.dept_id,d.dept_name
from employee e
Right join department d
on e.dept_id = d.dept_id;


-- Display the country,City and address from 3 different table
-- Address city_id - City city_id
-- City country_id - Country Country_id
-- use sakila;

-- ----------------------------------- Day 9 --------------------------------------
-- Display the country,City and address from 3 different table
-- Address city_id - City city_id
-- City country_id - Country Country_id
 use sakila;
select * from country;
select * from city;
select * from address;

select c1.Country,c2.city,a1.address from country c1
inner join city c2
on c1.country_id = c2.country_id
inner join address a1
on c2.city_id=a1.city_id
where country like "A%";

-- union
select 2 'No'
union
select 2 'No'
union
select 3 'No';

use practice;
select * from employees;
select * from offices;

select firstname,lastname,city,jobtitle,country
from employees e
left join offices o
on e.officecode=o.officecode
union
select firstname,lastname,city,jobtitle,country
from employees e
right join offices o
on e.officecode=o.officecode;

use joins;

select ifnull(e.emp_id,"NA") Emp_id,ifnull(e.emp_name,"NA"),
ifnull(e.dept_id,"NA"),ifnull(d.dept_name,"NA")
from employee e
left join department d
on e.dept_id = d.dept_id
union
select ifnull(e.emp_id,"NA")Emp_id,ifnull(e.emp_name,"NA") Emp_name,
ifnull(e.dept_id,"NA"),ifnull(d.dept_name,"NA")
from employee e
Right join department d
on e.dept_id = d.dept_id;

-- Cross Join
select * from font
cross join color;

select * from employee
cross join department;

-- Self Join
-- Employee name wise Manager name
select * from manager;
select m1.name Employee_name,m2.name Manager_name
from manager m1
join manager m2
on m1.manager_id = m2.id;

-- Display the employee name which are belonging from same manager
select m1.name Employee_name,m2.name,m3.name Manager_name
from manager m1
join manager m2
on m1.manager_id = m2.manager_id and m1.id <> m2.id 
join manager m3
on m1.manager_id = m3.id; 

select * from employee;

-- Display the employee name and their department name
select emp_name, dept_name from employee e
join department d
on e.dept_id = d.dept_id;

-- Display the employees which are belonging from same department with department name
/*
Ajay - Bharti
Neha -  Viraj
Bharti - Ajay
Viraj - Neha
*/
select * from employee;
select e.emp_name,e2.emp_name,e.dept_id,d.dept_name from employee e
join employee e2
on e.dept_id = e2.dept_id and e.emp_id <> e2.emp_id
join department d
on e2.dept_id = d.dept_id;

-- View

create view emp1 as
select * from employee 
where dept_id = 101;

select * from emp1
limit 1;

create view emp_table
as 
select e.emp_name 'Name',e2.emp_name,e.dept_id,d.dept_name from employee e
join employee e2
on e.dept_id = e2.dept_id and e.emp_id <> e2.emp_id
join department d
on e2.dept_id = d.dept_id;

select * from emp_table;

-- ----------------------------------- Day 10 -----------------------------------------
drop view emp1;

-- create view cross_join as
select * from color 
cross join
font;

select * from cross_join;

update cross_join
set color = "Black"
where color = "Red";

select * from employee;

drop view emp_age;
create view emp_age
as
select * from employee
where age >30 with check option;

select * from emp_age;

update emp_age
set age = 40
where emp_id = 3;

use practice;
select * from myemp;

-- create a view for employee whos salary > 10000 and dep_id should be 20,30,50,70,80,90
drop view emp;
create view emp1
as
select * from myemp
where salary>10000 and dep_id IN(20,30,50,70,80,90);

select * from emp1;

-- update dep_id IN 900 from views where dep_id  = 90
update emp
set dep_id = 900
where dep_id = 90;

-- Start transaction Delete all the records from views and then change the changes in original table also
start transaction ;
delete from emp;

-- Index
create database croudfunding;
use croudfunding;
select * from croudfunding_l;

select * from croudfunding_l
where id = 2355318;

drop index id on croudfunding_l;

create index id on croudfunding_l(id);
use practice;

create table students
(
id int  primary key ,
name varchar(30) ,
mob char(10)
-- 1.constraint `unique` unique(id,mob)
);

-- Types of Index
-- Unique
-- Full Text
-- Speical

-- 2. Unique
drop index unique_index on students;
create unique index unique_index on students(name,mob);

insert into students values
(1, "Shital", 9876787866),
(2, "Shital", 9876787862);

insert into students values
(3, "Priya", 9876787864),
(4, "Shital", 9876787864);

select * from students;

-- 3. Go to table - click on last second icon - do to index- select type of index and give the name
-- select the columns which you want to add in unique index then apply

-- ----------------------------------- Day 11 ------------------------------------------------------
-- Types of Subquery
-- Scalar - It will Return always 1 row 1 column
use practice;
select * from myemp;

select max(salary) from myemp;
select avg(salary) from myemp;

select First_name from myemp
where salary=(select max(salary) from myemp);

select * from myemp
where salary=(select min(salary) from myemp);

-- Multirow Subquery - Multiple rows and multiple columns
-- Display the employees whos salary is more than avg salary
select avg(salary) from myemp;

select * from myemp
where salary > (select avg(salary) from myemp);

-- Find the employees who's getting highest salary in each department
select dep_id,max(salary) from myemp
group by dep_id;

select first_name,dep_id,salary
 from myemp
 where (dep_id,salary) IN (
 select dep_id,max(salary) from myemp group by dep_id);
 
 -- Display the manager wise max salary and their manager name from myemp table
select mgr_id,max(salary) from myemp group by mgr_id;

select first_name,mgr_id,salary
from myemp
where (mgr_id,salary) IN
(select mgr_id,max(salary) from myemp group by mgr_id);

-- Correlated Subquery
select * from employees;
select * from offices;

-- Find the employees who not belonging from contry USA

select e.*, o.country
 from employees e
join offices o
on e.officecode = o.officecode
where country<>"USA";

select * from employees e
where not exists
(select * from offices o 
where e.officecode = o.officecode 
and o.country = "USA");

-- Display the employee name who's salary is greater than there
--  department avg salary
select * from employee_dept;

select dept,avg(salary)
from employee_dept
group by dept;

-- CSE - 2500
-- EC  - 3000

select * from employee_dept
where (salary) >= ANY (select avg(salary)
from employee_dept
group by dept); 

use practice;

select * 
from 
(select emp_id as e_id,first_name,dep_id from myemp) myemp
where e_id = 101;

use joins;
select * from employee;
select * from department;
-- Find the employees who is not have any department

select * from employee e
where  Not exists 
(select * from department d where e.dept_id = d.dept_id);

-- Find the departments In which we don't have any employees
select * from department d
where not exists (select * from employee e where d.dept_id = e.dept_id);

-- Case When
select * from student;
-- marks <=60 then fail else pass
select *, 
CASE
when marks>60 
then "Pass"
else
"Fail"
End Result
from student;

-- Marks >=85 then "A"
-- Marks >=75 then "B"
-- Marks >=65 then "C"
-- else 'D'
select *,
CASE
when marks>=85
then "A"
when marks >=75
then "B"
when marks>=65
then "C"
else "D"
end "Grade"
from student;

-- if dept_id = 10,20,30 then emp will eligible for travel otherwise not
use practice;

select *,
CASE 
when dep_id IN(10,20,30)
then "Eligible"
else "Not"
end Status
from myemp;

-- if emp beloging from 90 department and there salary>20000 he will be 
-- eligible  for travel
select *,
CASE
when dep_id = 90 and salary >20000
then 
"Eligible"
else
"Not"
end Status
from myemp;

-- if emp beloging from 90 department and there salary<20000 add 2000 
-- bonus in their salary
select *,
CASE
when dep_id = 90 and salary < 20000
then 
salary + 2000
else
Salary
end New_salary
from myemp;

-- ------------------------------- Day 12 -----------------------------------------------
-- Window Functions
-- 1. Agreegated Window Functions
-- Over()
-- Over(Order BY)
-- Over* Partitioned By)
select *,
sum(salary) Over() Total_Salary ,
Max(salary) Over() Maximum_Salary,
Min(Salary) Over() Minimum_Salary,
Avg(Salary) Over() Average_Salary,
Count(Salary) Over() Total_Employees
from myemp;

select *,
sum(salary) Over() as Total_Salary ,
concat(round((salary/sum(salary) Over()) * 100),"%") as 'Salary %'
from myemp;

select round(23.786);
select concat(4,"%");

select * from emp_details;
-- Q.1 Calculate Total_salary, Avg Salary, Max Salary using Over()
-- Q.2 Calculate Employee salary % 

-- Display the total salary for each department with all emp information
select *,
sum(salary) over() Total_salary,
sum(salary) over(partition by dept_name) "Total Dep_Sal"
from emp_details;

-- Display the Total employees and max salary for each department using window functions
select *,
count(salary) over(partition by dept_name) "Total Employees",
max(Salary) over(partition by dept_name) "Maximum Salary"
from emp_details;

-- Value Window Functions
-- Lag() - Previous value
-- Lead() - Next value

select *,
lag(salary,1,0) over() "Previous Salary",
lag(salary,2,0) over() "Prev to prev  Salary",
lead(salary,1,0) over() "Next Salary"
from emp_details;

-- Display all emp info with Prev salary and Next salary for each department

select *,
lag(salary,1,0) over(partition by dept_name) "Prev",
Lead(Salary,1,0) over(partition by dept_name) 'Next'
from emp_details;

use sakila;
select * from payment;

select date(payment_date) Date ,
count(payment_id)'Current Count',
lag(count(payment_id)) over(order by date(payment_date)) 'Prev Count'
from payment
group by date(payment_date);

select * from payment;

select date(Payment_date) date,
count(payment_id) 'Current Count',
lag(count(payment_id),1,0) over(order by date(Payment_date)) 'Prev Count',
concat(round(((count(payment_id) - lag(count(payment_id),1,0) 
over(order by date(Payment_date)))
/lag(count(payment_id),1,0) over(order by date(Payment_date)))*100),"%") "Count %"
from payment
group by date(Payment_date);

use practice;
select * from trains;

select *,
lead(time) over(partition by train_id) "Next Station Time",
subtime(lead(time) over(partition by train_id),Time) "Time Difference"
from trains;

select *,
lag(time) over(partition by train_id) "Prev Station Time",
subtime(Time,lag(time) over(partition by train_id)) "Time Difference"
from trains;

use practice;
select dept_name dep, count(id) Total
from emp_details
group by dep
order by Total;

-- Ranking Functions
-- Rank()
-- Row_Number()
-- Dense_Rank()

select * from student;

select *,
rank() over (order by marks desc) Rank1,
row_number() over(order by marks desc) Rank2,
dense_rank() over(order by marks desc) Rank3
from student;

select * from emp_details;
-- Display the ranking for each department using all rank functions

SELECT
  dept_name,
 sum(id) AS total_admissions
FROM emp_details
WHERE dept_name IN("Admin","HR") ;

-- -------------------------------- Day 13 ------------------------------------------
-- 3. Ranking Function
-- 1. Rank()
-- 2. Row_number()
-- 3. Desnse_rank()

select * from student;

select *,
rank() over(order by marks desc) "Rank",
row_number() over(order by marks desc) "Row_number",
dense_rank() over(order by marks desc) "Dense_Rank"
from student;

select * from emp_details;

-- Display emp info for the 1st ranking of each department
select * from 
(select *,
dense_rank() over(partition by dept_name order by salary desc) Rank_No
from emp_details) X
where Rank_No = 2;

with X as
(select *,
dense_rank() over(partition by dept_name order by salary desc) Rank_No
from emp_details)
select * from X
where Rank_No = 2;

select *, 
dense_rank() over(order by marks desc) "Dense_Rank"
from student;

select name,marks
from student
where marks=(select Max(marks) from student);

select * from 
(select *, 
dense_rank() over(order by marks desc) Dense_Rank1
from student) X
where Dense_Rank1=3;

-- Display the student who is getting lowest marks
select * from student
where marks = (select min(marks) from student);

select * from
(select *,
dense_rank() over(order by marks) Rank1
from student) X
where rank1 = 1;


-- Display the last 2 students who are getting lowest marks
select * from
(select *,
dense_rank() over(order by marks) Rank1
from student) X
where rank1 <=2;

-- Display the top 4 emp who are getting highest salary from myemp table 

select * from
(select * ,
dense_rank() over(order by salary desc) rank1
from myemp) ABC
where rank1 <=4;

-- IFNULL() 
create database functions;
use functions;

select * from salary1;

select ifnull("Hello","All");
select ifnull(null,"All");

select emp_id,name,ifnull(salary,0) Salary,
ifnull(salary,0) + 1000 Bonus
from salary1;

-- Coalesce()
select * from t1;

select id, coalesce(first_name,middle_name,last_name) Name
from t1;

-- Temporary Table
select * from emp_sal;

create temporary table temp as
select distinct * from emp_sal;

select * from temp;

create table ABC as 
select distinct * from emp_sal;

select * from abc;
truncate emp_sal;

insert into emp_sal select * from abc;

select * from emp_sal;

drop table temp;
drop table abc;
select * from temp;

-- Union & Union All

select * from emp_sal1
union
select * from emp_sal2;

select * from emp_sal1
union All
select * from emp_sal2;


select "1" Num
union
select "ABC";

use practice;
select * from myemp;

select  
"Total Salary" as 'Parameter',
sum(salary) 'Total Value'
from myemp
union
select 
"Maximum Salary" as 'Parameter',
Max(salary) 'Total Value'
from myemp
union
select 
"Average Salary" as 'Parameter',
Avg(salary) 'Total Value'
from myemp;

-- ----------------------------------------- Day 14 -------------------------------------------
-- Stored Procedure
-- Variable
DELIMITER $$
USE `practice`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `new_procedure1`()
BEGIN
declare X int;
set X = 20;
select X "X Values";
END$$
DELIMITER ;;
call new_procedure();

-- IN Parameter
DELIMITER $$
USE `practice`$$
CREATE PROCEDURE `Var2` (no1 int,no2 int)
BEGIN
declare X,Y int;
set X = no1;
Set Y = no2;
select X+Y "Addition";
END$$
DELIMITER ;
call var2(90,23);

-- Create a Procedure and ask the use 3 inputs and for multiplication
-- Create A procedure to calculate the percentage using obtain marks and total marks
DELIMITER $$
USE `practice`$$
CREATE PROCEDURE `Percentage` (obtain_marks float,Total_marks float)
BEGIN
declare x,y float;
set x = obtain_marks;
set y = Total_marks;
select concat(round((x/y)*100),"%") "Percentage";
END$$

DELIMITER ;

call Percentage(300,500);

--  Display the emp info according to user choice emp_id
DELIMITER $$
USE `practice`$$
CREATE PROCEDURE `Emp_info` (id int)
BEGIN
select * from myemp
where emp_id = id;
END$$
DELIMITER ;
call emp_info(109);

-- Display emp info where salary > user choice and dep_id also from user choice

DELIMITER $$
USE `practice`$$
CREATE PROCEDURE `Emp` (sal float,id int)
BEGIN
select * from myemp
where salary> sal and dep_id = id; 
END$$

DELIMITER ;

call emp(10000,100);

-- Out Parameter

drop procedure out_par;
DELIMITER $$
USE `practice`$$
CREATE PROCEDURE `out_par` (dep int,out total int)
BEGIN
select count(*) into total from myemp
where dep_id = dep;
END$$

DELIMITER ;

call out_par(70,@t);
select @t;

-- IF - Else

DELIMITER $$
USE `practice`$$
CREATE PROCEDURE `IF_Else` (num int)
BEGIN
if num<0
then
select "Num is Negative";
elseif num>0
then
select "Num is Positive";
else
select "Num is Zero";
end if;
END$$
DELIMITER ;

call if_else(0);

-- Loop

DELIMITER $$
USE `practice`$$
CREATE PROCEDURE `Loop1` (num int)
BEGIN
declare cnt int default 0 ;
myloop : loop
select "Hello World" ;
set cnt = cnt +1;
if cnt = num
then
leave myloop;
end if;
end loop myloop;
END$$
DELIMITER ;

call loop1(2);

-- Exception Handling/Error Handling
select * from fraud;
select * from payments;
desc payments;
desc fraud;

insert into payments 
values(1,20000);

insert into payments 
values(2,null);

insert into fraud
(client_id,message,tot)
values
(c_id,"Fraud Transaction",now());

-- Continue Handler
select * from payments;
DELIMITER $$
USE `practice`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `Er_Handling`(cid int,amt int)
BEGIN
declare continue handler for 1048
begin
insert into fraud
(client_id,message,tot)
values
(cid,"Fraud Transaction",now());
select * from fraud;
select "Fraud Transaction" status;
end;
insert into payments 
values(cid,amt);
select * from payments;
select " Transaction Sucessful" status;
END$$

DELIMITER ;
;
call er_handling(2,56000);
call er_handling(4,null);


-- Exit Handler
DELIMITER $$
USE `practice`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `Exit_Handler`(cid int,amt int)
BEGIN
declare exit handler for 1048
begin
insert into fraud
(client_id,message,tot)
values
(cid,"Fraud Transaction",now());
select * from fraud;
select "Fraud Transaction" status;
end;
insert into payments 
values(cid,amt);
select * from payments;
select " Transaction Sucessful" status;
END$$

DELIMITER ;

call Exit_Handler(5,null);

-- ---------------------------------- Day 15 ---------------------------------------
select * from products;
select * from orders;

-- User Defined Functions
SET GLOBAL log_bin_trust_function_creators = 1; 

-- Create Age Function
DELIMITER $$
USE `practice`$$
CREATE FUNCTION `Age` (dob date)
RETURNS INTEGER
BEGIN
declare X int;
select year(now())-year(dob) into X;
RETURN X;
END$$
DELIMITER ;

select age("2000-10-09") Age;

select * from myemp;

select *,age(hire_date) Exp from myemp;

-- create a function to calculate the percentage, Obtain marks and
-- total marks ask to users only.
DELIMITER $$
USE `practice`$$
CREATE FUNCTION `percentage` (obtain_marks int,Total_marks int)
RETURNS INTEGER
BEGIN
declare per int;
select round((obtain_marks/Total_marks)*100)  into per;
RETURN per;
END$$
DELIMITER ;

select concat(percentage(450,500),"%") Percentage;


-- ---------------------------- Day 16 ----------------------------
-- Trigger
/* 
Before Insert
Before Update
Before Delete
After Insert
After Update
After Delete
-- DML - Insert , Update. Delete
*/
select * from emp;
insert into emp
value
(1,"A",20),
(2,"B",-30);

desc emp;

-- Before insert
DELIMITER $$
USE `practice`$$
CREATE DEFINER = CURRENT_USER TRIGGER `practice`.`emp_BEFORE_INSERT` BEFORE INSERT ON `emp` FOR EACH ROW
BEGIN
if new.working_hrs<0
then 
set new.working_hrs=abs(new.working_hrs);
end if;
END$$
DELIMITER ;

insert into emp
value
(3,"A",-10),
(4,"B",-40);

select * from emp;

-- After Insert
select * from emp1;
select * from emp_audit;

insert into emp1
values(1,"A",23);

DELIMITER $$
USE `practice`$$
CREATE DEFINER = CURRENT_USER TRIGGER `practice`.`emp1_AFTER_INSERT` AFTER INSERT ON `emp1` FOR EACH ROW
BEGIN
insert into emp_audit
values(new.id,"New Emp Added",now());
END$$
DELIMITER ;

select * from emp1;
select * from emp_audit;

insert into emp1
values(2,"B",23);


-- Before Update
select * from product;
DELIMITER $$
USE `practice`$$
CREATE DEFINER = CURRENT_USER TRIGGER `practice`.`product_BEFORE_UPDATE` BEFORE UPDATE ON `product` FOR EACH ROW
BEGIN
if new.cost>15000
then
signal sqlstate "56000"
set message_text = "Cost is High";
end if;
END$$
DELIMITER ;

update product
set cost = cost+2000
where pid = 1;

update product
set cost = cost+1000
where pid = 1;

update product
set cost = cost+1000
where pid = 1;

update product
set cost = cost+1000
where pid = 2;

select * from product;

-- After Update
desc book_details;

alter table books
add column sales int default 0;


DELIMITER $$
USE `practice`$$
CREATE DEFINER = CURRENT_USER TRIGGER `practice`.`books_AFTER_UPDATE` AFTER UPDATE ON `books` FOR EACH ROW
BEGIN
declare qty int;
set qty = new.sales-old.sales;
insert into book_details
(bookid,title,authorid,qty,tos)
values
(old.bookid,old.title,old.authorid,qty,now());
END$$
DELIMITER ;

update  books
set sales = sales+2
where bookid = 1;

update books
set sales = sales+3
where bookid = 1;

update books
set sales = sales+3
where bookid = 3;

select * from books;
select * from book_details;

-- ----------------------- Day 17 -------------------------------
select * from emp10;
select * from emp_backup;

DELIMITER $$
USE `practice`$$
CREATE DEFINER = CURRENT_USER TRIGGER `practice`.`emp10_BEFORE_DELETE` BEFORE DELETE ON `emp10` FOR EACH ROW
BEGIN
insert into emp_backup
(emp_id,name,salary)
values
(old.emp_id,old.name,old.salary);
END$$
DELIMITER ;

delete from emp10 where emp_id = 3;

delete from emp10 where emp_id = 4;

delete from emp10;

select * from emp10;
select * from emp_backup;

-- After Delete
select * from emp_salary;
select * from budget;

insert into budget (total_salary)
 select sum(salary) from emp_salary; 

DELIMITER $$
USE `practice`$$
CREATE DEFINER = CURRENT_USER TRIGGER `practice`.`emp_salary_AFTER_DELETE` AFTER DELETE ON `emp_salary` FOR EACH ROW
BEGIN
update budget
set total_salary = total_salary-old.salary;

END$$
DELIMITER ;


delete from emp_salary 
where emp_id = 1;

delete from emp_salary 
where emp_id = 2;

select * from emp_salary;
select * from budget;




































































-- IN/OUT
-- IF-ELSE
-- LOOP
-- Error Handling/Exception Handling
































































































