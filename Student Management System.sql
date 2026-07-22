CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Major VARCHAR(20) NOT NULL,
    Age INT NOT NULL,
    GPA DECIMAL(3,1),

    CHECK (Age > 0),
    CHECK (GPA BETWEEN 0.0 AND 4.0)
);

INSERT INTO Students (StudentID, Name, Major, Age, GPA)
VALUES
(1, 'Ahmad', 'IT', 21, 3.5),
(2, 'Sara', 'CS', 20, 3.9),
(3, 'Ali', 'IT', 22, 2.8),
(4, 'Noor', 'SE', 19, 3.7),
(5, 'Omar', 'CS', 23, 3.2),
(6, 'Lina', 'IT', 20, 4.0),
(7, 'Ameer', 'SE', 21, 2.9),
(8, 'Rana', 'CS', 22, 3.6);

SELECT MAX(GPA) AS HighestGPA
FROM Students;

SELECT MIN(GPA) AS LowestGPA
FROM Students;

SELECT COUNT(*) AS TotalStudents
FROM Students;

SELECT SUM(GPA) AS TotalGPA
FROM Students;

SELECT AVG(GPA) AS AverageGPA
FROM Students;

SELECT *
FROM Students
WHERE Name LIKE 'A%';

SELECT *
FROM Students
WHERE Name LIKE '%ra%';

SELECT *
FROM Students
WHERE Name LIKE '%r';

SELECT *
FROM Students
WHERE Major = 'CS';

SELECT MAX(GPA) AS HighestGPA, MIN(GPA) AS LowestGPA
FROM Students;

SELECT COUNT(*) AS ITStudents
FROM Students
WHERE Major = 'IT';

SELECT AVG(GPA) AS AverageCSGPA
FROM Students
WHERE Major = 'CS';

SELECT MAX(GPA) AS HighestGPA, MIN(GPA) AS LowestGPA, AVG(GPA) AS AverageGPA, COUNT(*) AS TotalStudents
FROM Students;