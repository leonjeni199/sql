Create Table Official_Data (
ID INT, Designation Varchar(200),Salary int,Skills varchar(200));
Create Table Personal_Data (
ID INT,Name varchar (200)Unique,  Martial_Status Varchar(200),Phone int ,Location varchar(200));
Create Table Raw_Data (
Name varchar (200)Unique, Age INT,Bonus int ,Father_Name varchar(200));
select * from Official_data;
select * from Personal_data;
select * from Raw_data;
Insert into Official_data VALUES (11,'Tester',30000,'SQL');
Insert into Official_data VALUES (22,'Developer',50000,'Python');
Insert into Official_data VALUES (33,'Analyst',70000,'Cloud');
Insert into Official_data VALUES (44,'NetworkEng',40000,'Firewall');
Insert into Official_data VALUES (55,'Associate',60000,'Peoplecode');
Insert into Official_data VALUES (66,'WebDeveloper',55000,'HTMLandCSS');
Insert into Personal_data VALUES (11,'Deepak','Single',8825922614,'Nandambakkam');
Insert into Personal_data VALUES (22,'Vijay','Married',9994497414,'Hyderabad');
Insert into Personal_data VALUES (33,'Gokul','Single',8056112403,'Porur');
Insert into Personal_data VALUES (44,'Manoj','Married',9940369355,'Medavakkam');
Insert into Raw_data VALUES ('Deepak',29,12,'Ravi');
Insert into Raw_data VALUES ('Vijay',30,8,'Sunder');
Insert into Raw_data VALUES ('Gokul',28,11,'Sriram');
Insert into Raw_data VALUES ('Manoj',31,17,'Keseven');
Insert into Raw_data VALUES ('Akilan',32,13,'Murali');
Delete Raw_Data
Select * from official_data inner join Personal_Data on Official_data.ID = Personal_data.ID;
Select * from official_data LEFT join Personal_Data on Official_data.ID = Personal_data.ID;
Select * from official_data right join Personal_Data on Official_data.ID = Personal_data.ID;
Select * from official_data Full join Personal_Data on Official_data.ID = Personal_data.ID;

Select * from Personal_data inner join Raw_data on Personal_Data.Name = Raw_data.Name;

select * from Official_data;
select * from Personal_data;
select * from Raw_data;
ALTER Table Raw_Data ADD Martial_Status varchar(200);
Update Raw_Data SET Martial_status ='Single' where Name = 'Gokul' or Name = 'Akilan';
Update Raw_Data SET Martial_status ='Married' where Name = 'Vijay'or Name = 'Manoj' ;
select ID from Personal_data 
UNION All 
select ID from official_data;
select Name from personal_data
UNION ALL
select Name from raw_data;
Select Name,Martial_status from Personal_Data where personal_data.martial_status ='Single'
Union
Select Name,Martial_status from Raw_Data where Raw_Data.martial_status ='Single';
Select Min(Age) from Raw_Data;
Select Max(Age) from Raw_Data;
Select AVG(Age) from Raw_Data;
Select Sum(Age) from Raw_Data;
Select COUNT(Martial_status) from Raw_Data;
Select length(Martial_status) from Raw_Data;
Select Min(Salary) from Official_Data;
Select Max(Salary) from Official_Data;
Select AVG(Salary) from Official_Data;
Select Sum(Salary) from Official_Data;
Select upper(Martial_status) from Raw_Data;
Select lower(Martial_status) from Raw_Data;
Select COUNT(Location) from PERSONAL_DATA;
Select length(Location) from PERSONAL_DATA;
SELECT DISTINCT(Martial_Status) FROM Personal_Data;

Select Name from Personal_Data where EXISTS 
(SELECT Name from Raw_Data where Personal_data.Name = Raw_Data.name);

SELECT Father_Name,Martial_Status from Raw_Data where EXISTS 
(SELECT Name from Personal_Data where Raw_Data.Name = Personal_Data.name and Martial_status = 'Single');
