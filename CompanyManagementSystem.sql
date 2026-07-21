CREATE TABLE Departments (
    DepartmentID INT Identity(1,1) PRIMARY KEY ,
    DepartmentName VARCHAR(100) NOT NULL
);

CREATE TABLE Employees (
    EmployeeID INT Identity(1,1) PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    BirthDate DATE NOT NULL,
    PhoneNumber VARCHAR(20) NOT NULL,
    NationalID VARCHAR(30) NOT NULL UNIQUE,
    Nationality VARCHAR(50) NOT NULL,
    MaritalStatus VARCHAR(20),
    PersonalPhoto VARCHAR(255),
    EntryDate DATE NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Password VARCHAR(255) NOT NULL,
    Role VARCHAR(20) NOT NULL,
    DepartmentID INT,
    FOREIGN KEY (DepartmentID)
        REFERENCES Departments(DepartmentID)
);

CREATE TABLE Tasks (
    TaskID INT Identity(1,1) PRIMARY KEY,
    TaskTitle VARCHAR(150) NOT NULL,
    StartDate DATE NOT NULL,
    DueDate DATE NOT NULL,
    TaskDescription TEXT,
    ImportanceLevel VARCHAR(20) NOT NULL,
    EmployeeID INT NOT NULL,
    FOREIGN KEY (EmployeeID)
        REFERENCES Employees(EmployeeID)
);

CREATE TABLE ContactMessages (
    MessageID INT Identity(1,1) PRIMARY KEY,
    SenderEmail VARCHAR(100) NOT NULL,
    MessageBody TEXT NOT NULL
);