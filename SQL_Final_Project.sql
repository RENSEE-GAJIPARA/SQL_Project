CREATE DATABASE FinalProject;
USE FinalProject;

-- Departments Table
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50) NOT NULL
);

INSERT INTO Departments VALUES
(1,'Computer Science'),
(2,'Mathematics'),
(3,'Physics'),
(4,'Commerce'),
(5,'Biology'),
(6,'Statistics'),
(7,'AI');

-- Students Table
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100) UNIQUE,
    BirthDate DATE,
    EnrollmentDate DATE
);

INSERT INTO Students VALUES
(1,'John','Doe','john@email.com','2000-01-15','2022-08-01'),
(2,'Jane','Smith','jane@email.com','1999-05-25','2021-08-01'),
(3,'Alice','Brown','alice@email.com','2001-03-12','2023-07-15'),
(4,'Bob','White','bob@email.com','2000-09-10','2024-01-10'),
(5,'Charlie','Green','charlie@email.com','1998-12-22','2020-06-01'),
(6,'David','Black','david@email.com','2002-02-18','2024-02-20'),
(7,'Emma','Stone','emma@email.com','2001-07-30','2023-11-05'),
(8,'Frank','Miller','frank@email.com','1999-11-11','2022-03-10'),
(9,'Grace','Lee','grace@email.com','2000-06-06','2024-03-01'),
(10,'Henry','Clark','henry@email.com','2002-04-19','2023-09-12'),
(11,'Ivy','Hall','ivy@email.com','2001-08-23','2024-02-28'),
(12,'Jack','King','jack@email.com','2000-10-10','2023-10-01'),
(13,'Liam','Scott','liam@email.com','2001-01-01','2026-01-10'),
(14,'Noah','Adams','noah@email.com','2002-02-02','2026-02-15'),
(15,'Olivia','Baker','olivia@email.com','2003-03-03','2026-03-20');

-- Courses Table
CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    DepartmentID INT,
    Credits INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

INSERT INTO Courses VALUES
(101,'Introduction to SQL',1,3),
(102,'Data Structures',1,4),
(103,'Algorithms',1,4),
(104,'Calculus',2,3),
(105,'Linear Algebra',2,4),
(106,'Quantum Physics',3,4),
(107,'Mechanics',3,3),
(108,'Accounting',4,3),
(109,'Marketing',4,3),
(110,'Genetics',5,4),
(111,'Microbiology',5,4),
(112,'Statistics Basics',6,3),
(113,'Probability',6,4),
(114,'AI Fundamentals',7,4),
(115,'Machine Learning',7,4);

-- Instructors Table
CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    DepartmentID INT,
    Salary DECIMAL(10,2),
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

INSERT INTO Instructors VALUES
(1,'Alice','Johnson','alice@univ.com',1,60000),
(2,'Bob','Lee','bob@univ.com',2,55000),
(3,'Carol','King','carol@univ.com',1,65000),
(4,'David','Scott','david@univ.com',3,50000),
(5,'Emma','Watson','emma@univ.com',4,70000),
(6,'Frank','Moore','frank@univ.com',5,52000),
(7,'Grace','Taylor','grace@univ.com',6,58000),
(8,'Henry','Wilson','henry@univ.com',7,75000),
(9,'Ivy','Thomas','ivy@univ.com',1,61000),
(10,'Jack','Martin','jack@univ.com',2,54000),
(11,'Liam','White','liam@univ.com',3,53000),
(12,'Noah','Harris','noah@univ.com',4,69000),
(13,'Olivia','Clark','olivia@univ.com',5,56000),
(14,'Paul','Lewis','paul@univ.com',6,60000),
(15,'Quinn','Walker','quinn@univ.com',7,72000);

-- Enrollments Table
CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

INSERT INTO Enrollments VALUES
(1,1,101,'2022-08-01'),
(2,2,102,'2021-08-01'),
(3,3,101,'2023-07-15'),
(4,4,103,'2024-01-10'),
(5,5,104,'2020-06-01'),
(6,6,102,'2024-02-20'),
(7,7,101,'2023-11-05'),
(8,8,105,'2022-03-10'),
(9,9,106,'2024-03-01'),
(10,10,107,'2023-09-12'),
(11,11,108,'2024-02-28'),
(12,12,109,'2023-10-01'),
(13,13,114,'2026-01-12'),
(14,14,115,'2026-02-18'),
(15,15,113,'2026-03-22');


-- Perform CRUD Operations on all tables.
-- READ
SELECT * FROM Departments;
SELECT * FROM Students;
SELECT * FROM Courses;
SELECT * FROM Instructors;
SELECT * FROM Enrollments;

-- UPDATE
UPDATE Departments
SET DepartmentName ='Data Science'
WHERE DepartmentID = 7;

UPDATE Students
SET Email ='John.new@gmail.com'
WHERE StudentID = 1;

UPDATE Courses
SET Credits = 5
WHERE CourseID = 102;

UPDATE Instructors
SET DepartmentID = 2
WHERE InstructorID = 3;

UPDATE Enrollments
SET StudentID = 1
WHERE EnrollmentID = 6;

-- DELETE
DELETE FROM Departments
WHERE DepartmentID = 6;

DELETE FROM Students
WHERE StudentID = 15;

DELETE FROM Courses
WHERE CourseID = 110;

DELETE FROM Instructors
WHERE InstructorID = 10;

DELETE FROM Enrollments
WHERE EnrollmentID = 5;

-- Retrieve students who enrolled after 2022.
SELECT StudentID, FirstName, LastName, EnrollmentDate 
FROM Students WHERE YEAR(EnrollmentDate) > '2022';

-- Retrieve courses offered by the Mathematics department with a limit of 5 courses.
SELECT c.CourseName, d.DepartmentName 
FROM Courses c 
JOIN Departments d 
ON d.DepartmentID = c.DepartmentID
WHERE d.DepartmentID = 2 LIMIT 5;

-- Get the number of students enrolled in each course, filtering for courses with more than 1 students.
SELECT c.CourseName, COUNT(s.StudentID) AS TotalStudents FROM Students s
JOIN Enrollments e ON e.StudentID = s.StudentID
JOIN Courses c ON e.CourseID = c.CourseID
GROUP BY c.CourseName
HAVING COUNT(s.StudentID) > 1;

-- Find students who are enrolled in both Introduction to SQL and Data Structures.
SELECT s.StudentID, s.FirstName
FROM Students s
JOIN Enrollments e ON e.StudentID = s.StudentID
JOIN Courses c ON e.CourseID = c.CourseID
WHERE c.CourseName 
IN ('Introduction to SQL', 'Data Structures')
GROUP BY s.StudentID
HAVING COUNT(DISTINCT c.CourseName) = 2;

-- Find students who are enrolled in either Introduction to SQL or Data Structures.
SELECT s.StudentID, s.FirstName FROM Students s
JOIN Enrollments e ON e.StudentID = s.StudentID
JOIN Courses c ON e.CourseID = c.CourseID
WHERE c.CourseName 
IN ('Introduction to SQL', 'Data Structures');

-- Calculate the average number of credits for all courses.
SELECT CourseName, AVG(Credits) AS AvgCredit 
FROM Courses GROUP BY CourseName;

-- Get the maximum salary of instructors in the Computer Science department.
SELECT d.DepartmentName, MAX(i.Salary) AS MaxSalary 
FROM Instructors i 
JOIN Departments d 
ON d.DepartmentID = i.DepartmentID
WHERE d.DepartmentName = 'Computer Science';

-- Count the number of students enrolled in each department.
SELECT d.DepartmentName, COUNT(StudentID) AS TotalStudents 
FROM Departments d
JOIN Courses c ON c.DepartmentID = d.DepartmentID
JOIN Enrollments e ON e.CourseID = c.CourseID
GROUP BY d.DepartmentID;

-- INNER JOIN: Retrieve students and their corresponding courses.
SELECT s.FirstName, c.CourseName FROM Students s
JOIN Enrollments e ON e.StudentID = s.StudentID
JOIN Courses c ON c.CourseID = e.CourseID;

-- LEFT JOIN: Retrieve all students and their corresponding courses, if any.
SELECT s.FirstName, c.CourseName FROM Students s
LEFT JOIN Enrollments e ON e.StudentID = s.StudentID
LEFT JOIN Courses c ON c.CourseID = e.CourseID;

-- Subquery: Find students enrolled in courses that have more than 10 students.
SELECT DISTINCT s.StudentId, s.FirstName, 
s.LastName, e.CourseID FROM Students s
JOIN Enrollments e 
ON e.StudentID = s.StudentID
WHERE e.CourseID IN(
    SELECT CourseID FROM Enrollments
    GROUP BY CourseID
    HAVING COUNT(*) > 1 );

-- Extract the year from the EnrollmentDate of students.
SELECT  StudentID, FirstName, LastName, EnrollmentDate,
YEAR(EnrollmentDate) AS Year FROM Students;

-- Concatenate the instructor's first and last name.
SELECT FirstName, LastName,
CONCAT(FirstName, " ", LastName) AS FullName
FROM Instructors;

-- Calculate the running total of students enrolled in courses.
SELECT c.CourseName, COUNT(e.StudentID) AS TotalStudents, 
SUM(COUNT(e.StudentID))
OVER(ORDER BY c.courseID) AS RunningTotal
FROM Enrollments e
JOIN Courses c ON c.CourseID = e.CourseID
GROUP BY c.CourseID;

-- Label students as 'Senior' or 'Junior' based on their year of enrollment:
-- If the enrollment date is more than 4 years from the current date, 
-- label as 'Senior' Otherwise, label as 'Junior'
SELECT s.StudentID, s.FirstName, s.LastName,
CASE 
    WHEN e.EnrollmentDate <= DATE_SUB(CURDATE(), INTERVAL 4 YEAR) 
    THEN  'Senior'
    ELSE  'Junior'
END AS Status
FROM Students s
JOIN Enrollments e ON e.StudentID = s.StudentID;