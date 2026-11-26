Create database Product Management;
use Product Management;
 create table product(
    product_id int,
    product_name varchar(20),
    price int,
    quantity int,
    category varchar(20),
 );
 insert into product values(1,'Laptop',50000,10,'Electronics');
 insert into product values(2,'Mobile',30000,20,'Electronics');
 insert into product values(3,'TV',40000,15,'Electronics');
 insert into product values(4,'Shirt',800,50,'Apparel');
 insert into product values(5,'Pant',900,40,'Apparel');
 update product set price=45000 where product_id=2;
 delete from product where product_id=3;
select * from product where price<1000;