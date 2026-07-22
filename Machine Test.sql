create database CMS;
use CMS;
create table Department(Dept_ID int primary key, Department_Name varchar(50));
insert into Department(Dept_ID, Department_Name) values (1,'Computer Science'),(2,'Electronics'),(3,'Mechanical'),(4,'Civil');
create table Students(Student_ID int primary key, Name varchar(50), Dept_ID int, Year int, foreign key(Dept_ID) references Department(Dept_ID));
insert into Students(Student_ID, Name, Dept_ID, Year) values (101,'Arjun',1,4),(102,'Rahul',2,3),(103,'Anu',1,2),(104,'Neha',3,4),(105,'Akhil',4,1);
create table Faculty(Faculty_ID int primary key, Name varchar(50), Dept_ID int, foreign key(Dept_ID) references Department(Dept_ID));
insert into Faculty(Faculty_ID, Name, Dept_ID) values (1,'Thomas',1),(2,'Joseph',2),(3,'Meera',3),(4,'John',4);
create table Course(Course_ID varchar(10) primary key, Course_Name varchar(50), Faculty_ID int, foreign key(Faculty_ID) references Faculty(Faculty_ID));
insert into Course(Course_ID, Course_Name, Faculty_ID) values ('C101','DBMS',1),('C102','Python',1),('C103','Networks',2),('C104','Machine Design',3),('C105','Surveying',4);
create table Enrollment(Enroll_ID int primary key, Student_ID int, Course_ID varchar(10), Marks int, foreign key(Student_ID) references Students(Student_ID), foreign key(Course_ID) references Course(Course_ID));
insert into Enrollment(Enroll_ID, Student_ID, Course_ID, Marks) values (1,101,'C101',95),(2,101,'C102',90),(3,102,'C103',85),(4,103,'C101',88),(5,104,'C104',75),(6,105,'C105',80);
create table Attendance(Attendance_ID int primary key, Student_ID int, Percentage int, foreign key(Student_ID) references Students(Student_ID));
insert into Attendance(Attendance_ID, Student_ID, Percentage) values (1,101,95),(2,102,88),(3,103,75),(4,104,90),(5,105,65);
select s.Name,d.Department_Name,s.Year from Students s inner join Department d on s.Dept_ID=d.Dept_ID;

select s.Name,e.Marks from Enrollment e inner join Students s on e.Student_ID=s.Student_ID where e.Marks> (select avg(Marks) from Enrollment);

select d.Department_Name,count(s.Dept_ID) from Students s inner join Department d on s.Dept_ID=d.Dept_ID group by s.Dept_ID;

select f.Name,count(c.Faculty_ID) from Course c inner join Faculty f on c.Faculty_ID=f.Faculty_ID group by f.Faculty_ID having count(c.Faculty_ID)>1;
select d.Department_Name,count(s.Dept_ID) from Students s inner join Department d on s.Dept_ID=d.Dept_ID group by s.Dept_ID having count(s.Dept_ID)>1;
select s.Name,d.Dept_ID from Department d right join Students s on d.Dept_ID=s.Dept_ID where s.Dept_ID is NULL;
