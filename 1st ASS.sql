Create Table student_deepak(Student_ID int,Name varchar(200));
Select * From student_deepak;
Create Table course_deepak(Course_ID int,Course_Name varchar(200));
Select * From course_deepak;
Create Table semester_deepak(Semester_ID int,Semester_Name varchar(200), StartDate TIMESTAMP , Enddate TIMESTAMP);
Select * From semester_deepak;
Create Table student_course_deepak(Student_ID int,Course_ID int,Semester_ID int);
select * from student_course_deepak;
//Drop Table semester_deepak;
INSERT INTO student_deepak VALUES(1,'RAM');
INSERT INTO student_deepak VALUES(2,'JACK');
Insert into course_deepak values(1,'Economics 101'); 
Insert into course_deepak values(2,'Engineering 101');
Insert into semester_deepak values(1,'spring2016', Timestamp '2016-01-01 00:00:00',Timestamp '2016-04-15 00:00:00');
Insert into semester_deepak values(2,'fall2016', Timestamp '2016-08-01 00:00:00',Timestamp '2016-12-15 00:00:00'); 
Insert into student_course_deepak values(1,1,1);
Insert into student_course_deepak values(2,2,1);
Insert into student_course_deepak values(1,2,2);
///// FOR RAM
Select semester_deepak.semester_name,course_deepak.course_name from student_course_deepak 
inner join semester_deepak 
on student_course_deepak.Semester_ID = semester_deepak.Semester_ID
Inner JOIN course_deepak 
on student_course_deepak.course_id = course_deepak.course_id 
inner join student_deepak 
on student_course_deepak.student_id = student_deepak.student_id
Where student_deepak.name = 'RAM'; 
///// FOR Jack
Select semester_deepak.semester_name,course_deepak.course_name from student_course_deepak 
inner join semester_deepak on student_course_deepak.Semester_ID = semester_deepak.Semester_ID
INNER JOIN course_deepak on student_course_deepak.course_id = course_deepak.course_id 
inner join student_deepak on student_course_deepak.student_id = student_deepak.student_id
Where student_deepak.name = 'JACK'; 
////
Select semester_deepak.semester_name,course_deepak.course_name from student_course_deepak
inner join semester_deepak 
on student_course_deepak.Semester_ID = semester_deepak.Semester_ID
inner JOIN course_deepak 
on student_course_deepak.course_id = course_deepak.course_id 
inner join student_deepak 
on student_course_deepak.student_id = student_deepak.student_id
