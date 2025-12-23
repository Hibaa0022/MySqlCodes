create database Universitymanagementsystem;
use Universitymanagementsystem;
create table student (
     studentFN char(25),
	 studentLN char(25),
     studentID int PRIMARY KEY,
     studentDOB char(30),
     studentrollN int
     );
     
create table teacher(
     teacherFN char(25),
	 teacherLN char(25),
     teacherID char(25),
     teacherDOB char(30),
     studentID int,
	FOREIGN KEY (studentID) REFERENCES student(studentID)
     );
     
create table faculty(
     facultyFN char(25),
	 facultyLN char(25),
     facultyID int,
     facultyage char(30),
     facultygender char(30)
     );
     
create table staff(
     staffFN char(25),
	 staffLN char(25),
     staffID int,
	 staffage int,
     staffdepartment char(30)
     );
     
create table transport(
     driverFN char(25),
	 driverLN char(25),
     driverID int,
	 driverage char(30),
     drivergender char(30)
     );

create table Admin(
     AdminFN char(25),
	 AdminLN char(25),
     AdminID int,
	 Adminage char(30),
     Admingender char(30)
     );

create table department(
     departmentN char(25),
	 departmentblock char(25),
     departmentID int,
	 departmentstaff char(30),
    departmentfaculty char(30)
     );
     
INSERT INTO student VALUES
('hiba', 'khan', 01, 2005, 092 ),
('hiba', 'khan', 02, 2006, 093 ),
('maimoona', 'amjid', 03, 2007, 094 ),
('rabail', 'fatima', 04, 2008, 095 ),
('fatima', 'noor', 05, 2009, 096),
('ayesha', 'khan', 06, 2010, 097 ),
('abeer', 'ali', 07, 2011, 098 );

INSERT INTO teacher VALUES
('ali', 'khan', 10, 1890, 01 ),
('mehar', 'ali', 11, 1891, 02 ),
('sameen', 'ali', 12, 1892, 03 ),
('rabail', 'kashif', 13, 1893, 04 ),
('aimen', 'noor', 14, 1894, 05),
('ali', 'yonus', 15, 1895, 06 ),
('abeer', 'jadoon', 16, 1896, 07 );

INSERT INTO faculty VALUES
('A', 'B', 80, 50, 001 ),
('C', 'D', 81, 51, 002  ),
('E', 'F', 82, 52, 003 ),
('G', 'H', 83, 53, 004 ),
('I', 'J', 84, 54, 005 ),
('K', 'L', 85, 55, 005 ),
('M', 'N', 86, 56, 006 );


INSERT INTO staff VALUES
('A', 'B', 80, 50, 'F' ),
('C', 'D', 81, 51, 'M'  ),
('E', 'F', 82, 52, 'F' ),
('G', 'H', 83, 53, 'M' ),
('I', 'J', 84, 54, 'F' ),
('K', 'L', 85, 55, 'M' ),
('M', 'N', 86, 56, 'F' );

insert into staff values 
('Ali', 'Khan', 101, 30, 'IT'),
('Sara', 'Ahmed', 102, 28, 'HR'),
('Usman', 'Iqbal', 103, 35, 'Finance'),
('Ayesha', 'Malik', 104, 26, 'Marketing'),
('Bilal', 'Hassan', 105, 40, 'IT'),
('Nida', 'Zafar', 106, 32, 'Admin'),
('Hamza', 'Raza', 107, 29, 'Accounts');


insert into transport values 
('Imran', 'Ali', 201, '45', 'Male'),
('Zeeshan', 'Rafiq', 202, '38', 'Male'),
('Farhan', 'Malik', 203, '42', 'Male'),
('Adeel', 'Ahmed', 204, '36', 'Male'),
('Sajid', 'Hussain', 205, '50', 'Male'),
('Tariq', 'Aslam', 206, '41', 'Male'),
('Noman', 'Khalid', 207, '39', 'Male');


insert into Admin values 
('Hira', 'Shah', 301, '33', 'Female'),
('Omar', 'Farooq', 302, '40', 'Male'),
('Sana', 'Javed', 303, '29', 'Female'),
('Kashif', 'Rana', 304, '37', 'Male'),
('Laiba', 'Khalid', 305, '31', 'Female'),
('Fahad', 'Butt', 306, '34', 'Male'),
('Amna', 'Qureshi', 307, '28', 'Female');


insert into department values 
('IT', 'Block A', 401, 'Ali Khan', 'Dr. Asad'),
('HR', 'Block B', 402, 'Sara Ahmed', 'Dr. Uzma'),
('Finance', 'Block C', 403, 'Usman Iqbal', 'Dr. Khalid'),
('Marketing', 'Block D', 404, 'Ayesha Malik', 'Dr. Noor'),
('Accounts', 'Block E', 405, 'Hamza Raza', 'Dr. Junaid'),
('Admin', 'Block F', 406, 'Nida Zafar', 'Dr. Saira'),
('Transport', 'Block G', 407, 'Imran Ali', 'Dr. Faisal');

insert into staff VALUES
('O', 'P', 8, 55, 'F' ),
('Q', 'R', 1, 57, 'M'  ),
('S', 'T', 2, 61, 'F' ),
('U', 'H', 9, 62, 'M' ),
('V', 'J', 2, 89, 'F' ),
('K', 'W', 9, 55, 'M' ),
('Z', 'N', 6, 33, 'F' );

insert into staff values 
('Ali', 'Khan', 101, 30, 'IT'),
('Sara', 'Ahmed', 102, 28, 'HR'),
('Usman', 'Iqbal', 103, 35, 'Finance'),
('Ayesha', 'Malik', 104, 26, 'Marketing'),
('Bilal', 'Hassan', 105, 40, 'IT'),
('Nida', 'Zafar', 106, 32, 'Admin'),
('Hamza', 'Raza', 107, 29, 'Accounts');


insert into transport values 
('Imran', 'Ali', 201, '45', 'Male'),
('Zeeshan', 'Rafiq', 202, '38', 'Male'),
('Farhan', 'Malik', 203, '42', 'Male'),
('Adeel', 'Ahmed', 204, '36', 'Male'),
('Sajid', 'Hussain', 205, '50', 'Male'),
('Tariq', 'Aslam', 206, '41', 'Male'),
('Noman', 'Khalid', 207, '39', 'Male');


insert into Admin values 
('Hira', 'Shah', 301, '33', 'Female'),
('Omar', 'Farooq', 302, '40', 'Male'),
('Sana', 'Javed', 303, '29', 'Female'),
('Kashif', 'Rana', 304, '37', 'Male'),
('Laiba', 'Khalid', 305, '31', 'Female'),
('Fahad', 'Butt', 306, '34', 'Male'),
('Amna', 'Qureshi', 307, '28', 'Female');


insert into department values 
('IT', 'Block A', 401, 'Ali Khan', 'Dr. Asad'),
('HR', 'Block B', 402, 'Sara Ahmed', 'Dr. Uzma'),
('Finance', 'Block C', 403, 'Usman Iqbal', 'Dr. Khalid'),
('Marketing', 'Block D', 404, 'Ayesha Malik', 'Dr. Noor'),
('Accounts', 'Block E', 405, 'Hamza Raza', 'Dr. Junaid'),
('Admin', 'Block F', 406, 'Nida Zafar', 'Dr. Saira'),
('Transport', 'Block G', 407, 'Imran Ali', 'Dr. Faisal');



UPDATE student
SET studentrollN = 100
WHERE studentID = 2;


DELETE FROM student
WHERE studentID = 3;
drop database Universitymanagementsystem;


select * from student;
select * from teacher;
select * from staff;
select * from faculty;

select DISTINCT departmentN from department;


select staffFN AS 'First Name'
from staff;


select AdminFN, AdminLN, Admingender
from Admin
where Admingender = 'Female';


select staffage
from staff
ORDER BY staffage asc;


select staffage
from staff
ORDER BY staffage desc;


select s.staffFN, s.staffLN, d.departmentN, d.departmentblock
from staff s
JOIN department d
on s.staffdepartment = d.departmentN;



SELECT COUNT(*)  FROM student;


SELECT COUNT(*) FROM teacher;

SELECT COUNT(*) 
FROM Admin
WHERE Admingender = 'Female';


SELECT AVG(staffage)
FROM staff;


SELECT MAX(staffage)
FROM staff;


SELECT MIN(staffage) 
FROM staff;

SELECT SUM(staffage)
FROM staff;


SELECT * FROM staff
WHERE staffFN LIKE 'A%';


SELECT * FROM Admin
WHERE AdminFN LIKE '%a%';


SELECT DISTINCT Admingender
FROM Admin;



SELECT departmentN, departmentblock
FROM department
WHERE departmentstaff IN (
    SELECT CONCAT(staffFN, ' ', staffLN)
    FROM staff
    WHERE staffdepartment = 'IT'
);

SELECT 
    s.staffFN,
    s.staffLN,
    d.departmentN,
    d.departmentblock
FROM staff s
RIGHT JOIN department d
ON s.staffdepartment = d.departmentN
ORDER BY d.departmentN;



