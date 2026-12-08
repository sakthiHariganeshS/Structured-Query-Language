use employeedb;
 create table salestb(sales_id int,emp_name varchar(20),department varchar(20),sales_amount int,salesdate date);
 insert into salestb values(1,'tom','sales',50000,'2022-01-01');
 insert into salestb values(2,'jerry','sales',60000,'2022-01-02');
 insert into salestb values(3,'peter','sales',70000,'2022-01-03');
 select emp_name,sum(sales_amount) as total_sales
from salestb
group by emp_name;


select department,sum(sales_amount) as department_total
from salestb
group by department;


select
sales_id,
emp_name,
department,
sales_amount,
sum(sales_amount) over(order by sales_id) as running_total
from sales;


select
sales_id,
emp_name,
department,
sales_amount,
sum(sales_amount) over(
partition by department
order by sales_id
) as department_running_total
from sales;
