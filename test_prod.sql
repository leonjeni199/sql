Select * from students;
Insert into students(ID,Name,Address,Marks)VALUES('5','DEEPAN','chennai','59');
Insert into students(ID,Name,Address,Marks)VALUES('6','AKILAN','chennai','46');
Insert into students(ID,Name,Address,Marks)VALUES('7','KARTHICK','chennai','61');
Create table students (ID int,Name varchar(20), Address varchar(20), Marks int );
Insert into students
VALUES
('6','AKILAN','chennai','46'),
('7','KARTHICK','chennai','61');
Update students
set address = 'Hyderad'
Where ID = 3;
Update students
set Name = 'DeepanRIO'
Where Name = 'DEEPAN';
Alter Table student
ADD PhoneNO INT;
Select * from students;
DELETE FROM Students where ID = 5;
Alter Table student
ADD hobbies INT;
truncate table students;
drop table students;
update students set ID = 4,name = 'Gokul',address = 'Porur',Marks = 77 where ID = 5;

