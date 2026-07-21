create table Cities (
	CityID int identity(1,1) PRIMARY KEY,
	CityName varchar(100) not null unique
);

create table Students (
	StudentID int identity(1,1) PRIMARY KEY,
	Firstname varchar(50) not null,
	Lastname varchar(50) not null,
	Email varchar(100) not null unique,
	Phonenumber varchar(10) not null,
	CityID int not null,
	
	foreign key (cityID)
		references Cities(CityID)
);

CREATE TABLE Instructors (
    InstructorID int identity(1,1) PRIMARY KEY,
    FirstName varchar(50) NOT NULL,
    LastName varchar(50) NOT NULL,
    Email varchar(100) NOT NULL UNIQUE,
    PhoneNumber varchar(20) NOT NULL,
    Specialty varchar(100) NOT NULL
);

CREATE TABLE Courses (
    CourseID int identity(1,1) PRIMARY KEY,
    CourseName varchar(100) NOT NULL,
    CourseDescription varchar(255),
    DurationHours int NOT NULL,
    InstructorID int NOT NULL,

    FOREIGN KEY (InstructorID)
        REFERENCES Instructors(InstructorID),

    CHECK (DurationHours > 0)
);

CREATE TABLE Enrollments (
    EnrollmentID INT IDENTITY(1,1) PRIMARY KEY,
    StudentID INT NOT NULL,
    CourseID INT NOT NULL,
    EnrollmentDate DATE NOT NULL,
    FinalGrade DECIMAL(5,2),
    CompletionStatus VARCHAR(20) NOT NULL,

    FOREIGN KEY (StudentID)
        REFERENCES Students(StudentID)
        ON DELETE CASCADE,

    FOREIGN KEY (CourseID)
        REFERENCES Courses(CourseID)
        ON DELETE CASCADE,

    UNIQUE (StudentID, CourseID),

    CHECK (
        FinalGrade IS NULL
        OR FinalGrade BETWEEN 0 AND 100
    ),

    CHECK (
        CompletionStatus IN (
            'Completed',
            'In Progress',
            'Dropped'
        )
    )
);

--------------------------------

INSERT INTO Cities (CityName)
VALUES
('Amman'),
('Irbid'),
('Zarqa'),
('Aqaba'),
('Salt'),
('Madaba'),
('Jerash'),
('Karak');

INSERT INTO Students
(FirstName, LastName, Email, PhoneNumber, CityID)
VALUES
('Ahmad', 'Saleh', 'ahmad.saleh@email.com', '0791111111', 1),
('Lina', 'Khalil', 'lina.khalil@email.com', '0792222222', 2),
('Adam', 'Nasser', 'adam.nasser@email.com', '0793333333', 1),
('Sara', 'Omar', 'sara.omar@email.com', '0794444444', 3),
('Noor', 'Ali', 'noor.ali@email.com', '0795555555', 4),
('Ali', 'Hassan', 'ali.hassan@email.com', '0796666666', 2),
('Maya', 'Samir', 'maya.samir@email.com', '0797777777', 5),
('Rana', 'Fadi', 'rana.fadi@email.com', '0798888888', 6);

INSERT INTO Instructors
(FirstName, LastName, Email, PhoneNumber, Specialty)
VALUES
('Ahmad', 'Nasser', 'ahmad.nasser@center.com', '0781111111', 'Databases'),
('Sara', 'Khaled', 'sara.khaled@center.com', '0782222222', 'Web Development'),
('Omar', 'Saleh', 'omar.saleh@center.com', '0783333333', 'Python Programming'),
('Lina', 'Ahmad', 'lina.ahmad@center.com', '0784444444', 'Data Analysis'),
('Ali', 'Sami', 'ali.sami@center.com', '0785555555', 'Cybersecurity'),
('Noor', 'Hassan', 'noor.hassan@center.com', '0786666666', 'UI/UX Design'),
('Rami', 'Fares', 'rami.fares@center.com', '0787777777', 'Project Management'),
('Maya', 'Yousef', 'maya.yousef@center.com', '0788888888', 'Cloud Computing');

INSERT INTO Courses
(CourseName, CourseDescription, DurationHours, InstructorID)
VALUES
('Database Fundamentals', 'Introduction to relational databases and SQL', 40, 1),
('Web Development', 'HTML, CSS and JavaScript fundamentals', 60, 2),
('Python Programming', 'Programming fundamentals using Python', 50, 3),
('Data Analysis', 'Data analysis and visualization', 45, 4),
('Cybersecurity Basics', 'Introduction to cybersecurity concepts', 35, 5),
('UI UX Design', 'User interface and user experience design', 30, 6),
('Project Management', 'Project planning and management fundamentals', 25, 7),
('Advanced SQL', 'Advanced SQL queries and database concepts', 40, 1);

INSERT INTO Enrollments
(StudentID, CourseID, EnrollmentDate, FinalGrade, CompletionStatus)
VALUES
(1, 1, '2025-12-01', 92, 'Completed'),
(1, 2, '2026-01-20', 85, 'In Progress'),
(2, 1, '2026-02-10', 88, 'Completed'),
(2, 3, '2026-02-15', 76, 'In Progress'),
(3, 2, '2026-03-01', 69, 'Completed'),
(3, 4, '2026-03-05', 81, 'Completed'),
(4, 5, '2026-01-05', 90, 'Completed'),
(4, 1, '2026-01-25', 84, 'In Progress'),
(5, 6, '2026-02-01', 55, 'Dropped'),
(5, 3, '2026-02-03', 72, 'In Progress'),
(6, 7, '2026-02-20', 95, 'Completed'),
(6, 4, '2026-03-10', 68, 'In Progress'),
(7, 1, '2026-01-30', 60, 'Dropped'),
(7, 5, '2026-02-07', 74, 'In Progress'),
(8, 2, '2026-03-15', 82, 'Completed'),
(8, 7, '2026-03-18', 77, 'In Progress');

SELECT *
FROM Students;

SELECT *
FROM Instructors;

SELECT *
FROM Courses;

SELECT * 
FROM Courses
INNER JOIN Enrollments
ON Courses.CourseID = Enrollments.CourseID
WHERE Enrollments.CompletionStatus = 'Completed';

SELECT * 
FROM Students
INNER JOIN Enrollments
ON Students.StudentID = Enrollments.StudentID
INNER JOIN Courses
ON Enrollments.CourseID = Courses.CourseID
WHERE Enrollments.FinalGrade > 80;

SELECT *
FROM Students
INNER JOIN Cities
ON Cities.CityID = Students.CityID
WHERE Cities.CityName = 'Amman';

SELECT *
FROM Courses
INNER JOIN Instructors
ON Courses.InstructorID = Instructors.InstructorID
WHERE Instructors.FirstName = 'Ahmad' AND Instructors.LastName = 'Nasser';

SELECT *
FROM Students
INNER JOIN Enrollments
ON Students.StudentID = Enrollments.StudentID
INNER JOIN Courses
ON Enrollments.CourseID = Courses.CourseID
WHERE Enrollments.EnrollmentDate > '2026-02-01';

SELECT *
FROM Students
WHERE FirstName LIKE 'A%';

SELECT * 
FROM Students
INNER JOIN Enrollments
ON Students.StudentID = Enrollments.StudentID
INNER JOIN Courses
ON Enrollments.CourseID = Courses.CourseID
WHERE Enrollments.FinalGrade BETWEEN 70 AND 80;

UPDATE Enrollments
SET FinalGrade = 96
WHERE EnrollmentID = 1;

UPDATE Students
SET CityID = 3
WHERE StudentID = 1;

UPDATE Courses
SET CourseName = 'Relational Database Systems'
WHERE CourseID = 1;

UPDATE Instructors
SET PhoneNumber = '0789999999', Specialty = 'Database Administration'
WHERE InstructorID = 1;

UPDATE Enrollments
SET CompletionStatus = 'Completed'
WHERE EnrollmentID = 2;

DELETE FROM Students
WHERE Students.StudentID = 5;

DELETE FROM Courses
WHERE Courses.CourseID = 5;

DELETE FROM Enrollments
WHERE Enrollments.EnrollmentID = 5;

DELETE FROM Students
WHERE StudentID IN (
    SELECT StudentID
    FROM Enrollments
    WHERE CompletionStatus = 'Dropped'
);

DELETE FROM Enrollments
WHERE FinalGrade < 60;

SELECT Students.Firstname AS StudentName, Instructors.FirstName AS InstructorsName
FROM Students
INNER JOIN Enrollments
ON Students.StudentID = Enrollments.StudentID
INNER JOIN Courses
ON Enrollments.CourseID = Courses.CourseID
INNER JOIN Instructors
ON Courses.InstructorID = Instructors.InstructorID;

SELECT Students.FirstName AS StudentName, Cities.CityName
FROM Students
LEFT JOIN Cities 
ON Students.CityID = Cities.CityID;

SELECT Courses.CourseName, Instructors.FirstName AS InstructorName
FROM Courses 
RIGHT JOIN Instructors 
ON Courses.InstructorID = Instructors.InstructorID;

SELECT Students.FirstName AS StudentName, Courses.CourseName
FROM Students 
FULL OUTER JOIN Enrollments 
ON Students.StudentID = Enrollments.StudentID
FULL OUTER JOIN Courses 
ON Enrollments.CourseID = Courses.CourseID;

EXEC sp_rename 'Instructors', 'Trainers';

EXEC sp_rename 'Trainers.Specialty', 'Expertise';

ALTER TABLE Trainers
ADD ExperienceYears INT NULL;

ALTER TABLE Trainers
DROP COLUMN ExperienceYears;

ALTER TABLE Trainers
ALTER COLUMN PhoneNumber VARCHAR(20) NOT NULL;

SELECT Courses.CourseName, COUNT(Enrollments.StudentID) AS NumberOfStudents
FROM Courses
LEFT JOIN Enrollments
ON Courses.CourseID = Enrollments.CourseID
GROUP BY Courses.CourseName;

SELECT Courses.CourseName, AVG(Enrollments.FinalGrade) AS AverageGrade
FROM Courses
LEFT JOIN Enrollments
ON Courses.CourseID = Enrollments.CourseID
GROUP BY Courses.CourseName;

SELECT MAX(FinalGrade) AS HighestGrade
FROM Enrollments;

SELECT MIN(FinalGrade) AS LowestGrade
FROM Enrollments;

SELECT Students.FirstName AS StudentName, Courses.CourseName, Enrollments.FinalGrade
FROM Students
INNER JOIN Enrollments
ON Students.StudentID = Enrollments.StudentID
INNER JOIN Courses
ON Enrollments.CourseID = Courses.CourseID
ORDER BY Enrollments.FinalGrade DESC;

SELECT *
FROM Courses
ORDER BY CourseName ASC;

SELECT Cities.CityName, COUNT(Students.StudentID) AS NumberOfStudents
FROM Cities
LEFT JOIN Students
ON Cities.CityID = Students.CityID
GROUP BY Cities.CityName;