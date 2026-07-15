DROP DATABASE IF EXISTS UniversityDB;
CREATE DATABASE UniversityDB;
USE UniversityDB;
CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50) NOT NULL
);
CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL,
    DeptID INT,
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);
INSERT INTO Departments VALUES
(1,'Computer Science'),
(2,'Electronics'),
(3,'Mechanical'),
(4,'Civil'),
(5,'Management');
INSERT INTO Courses VALUES
(101,'Data Structures',1),
(102,'Database Management',1),
(103,'Cyber Security',1),
(104,'Digital Electronics',2),
(105,'Microprocessors',2),
(106,'Thermodynamics',3),
(107,'Machine Design',3),
(108,'Surveying',4),
(109,'Construction Management',4),
(110,'Marketing Management',5);
SELECT * FROM Departments;
SELECT * FROM Courses;
SELECT DeptName,
(
    SELECT COUNT(*)
    FROM Courses C
    WHERE C.DeptID = D.DeptID
) AS TotalCourses
FROM Departments D;
SELECT DeptName
FROM Departments D
WHERE
(
    SELECT COUNT(*)
    FROM Courses C
    WHERE C.DeptID = D.DeptID
) > 2;