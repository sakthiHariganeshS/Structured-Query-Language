
create database employeedb;

use employeedb;

create table employee (
    emp_id int primary key,
    name varchar(50),
    salary int,
    department varchar(50),
    age int
);

insert into employee(emp_id, name, salary, department, age)
values
(101, 'arun', 35000, 'it', 25),
(102, 'bala', 25000, 'hr', 22),
(103, 'charan', 45000, 'it', 28),
(104, 'david', 30000, 'finance', 32),
(105, 'hari', 40000, 'hr', 27),
(106, 'kumar', 28000, 'it', 30);

select * from employee where salary > 30000;

select * from employee where department = 'it';

select * from employee where age between 22 and 30;
select
    emp_id,
    name,
    department,
    salary,
    row_number() over (
        partition by department
        order by salary desc
    ) as row_num
from employee;
select
    emp_id,
    name,
    department,
    salary,
    rank() over (
        partition by department
        order by salary desc
    ) as emp_rank
from employee;
select
    emp_id,
    name,
    department,
    salary,
    dense_rank() over (
        partition by department
        order by salary desc
    ) as dense_emp_rank
from employee;


create database productdb;

use productdb;

create table product (
    product_id int primary key,
    product_name varchar(50),
    price int,
    category varchar(50)
);

insert into product(product_id, product_name, price, category)
values
(101, 'laptop', 55000, 'electronics'),
(102, 'mobile', 25000, 'electronics'),
(103, 'keyboard', 1500, 'accessories'),
(104, 'mouse', 800, 'accessories'),
(105, 'chair', 5000, 'furniture'),
(106, 'table', 8000, 'furniture'),
(107, 'headphones', 3000, 'electronics'),
(108, 'monitor', 12000, 'electronics');

select * from product
where price > 1000 and category = 'electronics';

select * from product
where category = 'electronics' or category = 'furniture';
select * from product
where not category = 'electronics';
select * from product
where category in ('electronics', 'furniture', 'accessories');
select * from product
where price between 1000 and 10000;
select * from product
where product_name like 'm%';
