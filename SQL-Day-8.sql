CREATE DATABASE SQLJOINS;
USE SQLJOINS;

CREATE TABLE Table1 (
    ID VARCHAR(10)
);

INSERT INTO Table1 (ID) VALUES
(1),
(1),
(2),
(2),
("NULL"),
(3),
(4),
(null);

SELECT * FROM Table1;

SELECT * FROM Table2;


CREATE TABLE Table2 (
    ID VARCHAR(10) NULL
);


INSERT INTO Table2 (ID) VALUES
(1),
(1),
(2),
(4),
(null),
(4),
(2),
("NULL");


select * FROM table1
join table2 on table1.id = table2.id;

select * FROM table1
inner join table2 on table1.id = table2.id;

select * FROM table1
right join table2 on table1.id = table2.id;

select * FROM table1
left join table2 on table1.id = table2.id;
