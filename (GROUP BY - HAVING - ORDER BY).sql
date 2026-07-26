CREATE TABLE Employees
(
    EmployeeID INT PRIMARY KEY IDENTITY(1,1),

    Name NVARCHAR(100) NOT NULL,

    Department NVARCHAR(50) NOT NULL,

    Salary DECIMAL(10,2) NOT NULL
        CHECK (Salary > 0),

    Age INT NOT NULL
        CHECK (Age >= 18),

    City NVARCHAR(50) NOT NULL
);

INSERT INTO Employees
    (Name, Department, Salary, Age, City)
VALUES
    ('Ahmad',  'IT',        6500, 25, 'Amman'),
    ('Sara',   'IT',        5500, 27, 'Amman'),
    ('Omar',   'IT',        4800, 24, 'Irbid'),
    ('Lina',   'IT',        7200, 30, 'Amman'),

    ('Khaled', 'HR',        4000, 32, 'Zarqa'),
    ('Rana',   'HR',        4500, 29, 'Amman'),
    ('Noor',   'HR',        3500, 26, 'Zarqa'),

    ('Ali',    'Sales',     6000, 31, 'Irbid'),
    ('Maya',   'Sales',     5200, 28, 'Amman'),
    ('Sami',   'Sales',     5800, 35, 'Irbid'),
    ('Huda',   'Sales',     4700, 25, 'Zarqa'),

    ('Yousef', 'Finance',   8000, 38, 'Amman'),
    ('Reem',   'Finance',   7500, 34, 'Irbid'),
    ('Dana',   'Finance',   6800, 29, 'Amman'),

    ('Tareq',  'Marketing', 3000, 23, 'Zarqa'),
    ('Aya',    'Marketing', 4200, 27, 'Irbid');

SELECT Department, COUNT(EmployeeID) AS EmployeeCount
FROM Employees
GROUP BY Department;

SELECT Department, CAST(AVG(Salary) AS DECIMAL (10,2)) AS AverageSalary
FROM Employees
GROUP BY Department;

SELECT Department, MAX(Salary) AS HighestSalary
FROM Employees
GROUP BY Department;

SELECT City, SUM(Salary) AS TotalSalaries
FROM Employees
GROUP BY City;

SELECT Department, COUNT(EmployeeID) AS EmployeeCount
FROM Employees
GROUP BY Department
HAVING COUNT(EmployeeID) > 3;

SELECT City, CAST(AVG(Salary) AS DECIMAL(10,2)) AS AverageSalary
FROM Employees
GROUP BY City
HAVING AVG(Salary) > 5000;

SELECT Department, SUM(Salary) AS TotalSalaries
FROM Employees
GROUP BY Department
HAVING SUM(Salary) > 15000;

SELECT Department, MIN(Salary) AS LowestSalary
FROM Employees
GROUP BY Department
HAVING MIN(Salary) > 3000;

SELECT *
FROM Employees
ORDER BY Salary DESC;

SELECT *
FROM Employees
ORDER BY Name;

SELECT *
FROM Employees
ORDER BY Age;

SELECT *
FROM Employees
ORDER BY Department ASC, Salary DESC;

SELECT Department, COUNT(EmployeeID) AS EmployeeCount
FROM Employees
GROUP BY Department
HAVING COUNT(EmployeeID) > 2
ORDER BY EmployeeCount DESC;

SELECT Department, CAST(AVG(Salary) AS DECIMAL(10,2)) AS AverageSalary
FROM Employees
GROUP BY Department
HAVING AVG(Salary) > 4000
ORDER BY AverageSalary DESC;

SELECT City, SUM(Salary) AS TotalSalaries
FROM Employees
GROUP BY City
HAVING SUM(Salary) > 10000
ORDER BY City ASC;

SELECT Department, COUNT(EmployeeID) AS EmployeeCount,
       CAST(AVG(Salary)AS DECIMAL(10,2)) AS AverageSalary,
       MAX(Salary) AS HighestSalary

FROM Employees
GROUP BY Department
HAVING AVG(Salary) > 5000
ORDER BY HighestSalary DESC;