Create database basics;
use basics;
create table first(
    id int,
    names varchar(20),
    age int,
    department varchar(20),
    mark int
);
insert into(id,names,age,department,mark) values(1,'ajay',20,'it',100);
insert into(id,names,age,department,mark) values(2,'sai',18,'cse',79);
insert into(id,names,age,department,mark) values(3,'kumar',17,'ece',78);
insert into(id,names,age,department,mark) values(4,'raj',19,'eee',100);

update first set names='raju' where id=1;
delete from first where id=2;
select * from first where mark>80;