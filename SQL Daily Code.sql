-- ---------------------------------------- Day 1 ----------------------------------------------------------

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









				
                
                
