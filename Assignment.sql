Create database employee management;
use employee management;
create table employee(
    emp_id int,
    emp_name varchar(20),
    emp_salary int,
    department varchar(20),
    age int,
    city varchar(20)
);

insert into employee (emp_id,emp_name,emp_salary,department,age,city) values(1,'Rahul',10000,'HR',25,'Mumbai');
insert into employee (emp_id,emp_name,emp_salary,department,age,city) values(2,'Raj',20000,'Finance',30,'Chennai');
insert into employee (emp_id,emp_name,emp_salary,department,age,city) values(3,'Rohan',30000,'IT',35,'Delhi');
insert into employee (emp_id,emp_name,emp_salary,department,age,city) values(4,'Ramesh',40000,'Marketing',40,'Madurai');
insert into employee (emp_id,emp_name,emp_salary,department,age,city) values(5,'Ravi',50000,'Sales',45,'Trichy');

select * from employee;
update employee set emp_salary=55000 where emp_id=1;
delete from employee where city='Madurai';
select * from employee where emp_salary>30000;