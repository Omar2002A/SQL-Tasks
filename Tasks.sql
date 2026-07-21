CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Phone VARCHAR(20),
    Address VARCHAR(200),
    City VARCHAR(50),
    Country VARCHAR(50),
    DateOfBirth DATE,
    Gender CHAR(1),
    RegistrationDate DATE,
    Status VARCHAR(20)
);

INSERT INTO Customers
(CustomerID, FirstName, LastName, Email, Phone, Address, City, Country, DateOfBirth, Gender, RegistrationDate, Status)
VALUES
(1, 'Omar', 'Mushref', 'omar@gmail.com', '0798982249', 'Main Street', 'Amman', 'Jordan', '2002-05-10', 'M', '2026-07-21', 'Active'),
(2, 'Sara', 'Ahmad', 'sara@gmail.com', '0791111111', 'King Abdullah St', 'Irbid', 'Jordan', '2001-08-15', 'F', '2026-07-21', 'Active'),
(3, 'Ali', 'Khaled', 'ali@gmail.com', '0792222222', 'University Road', 'Zarqa', 'Jordan', '2000-12-20', 'M', '2026-07-21', 'Inactive'),
(4, 'Lina', 'Yousef', 'lina@gmail.com', '0793333333', 'Airport Road', 'Aqaba', 'Jordan', '2003-03-18', 'F', '2026-07-21', 'Active'),
(5, 'Ahmad', 'Salem', 'ahmad@gmail.com', '0794444444', 'Downtown', 'Salt', 'Jordan', '1999-11-25', 'M', '2026-07-21', 'Active');

----------------------------------

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT NOT NULL,
    OrderDate DATE NOT NULL,
    TotalAmount DECIMAL(10,2) NOT NULL,
    PaymentMethod VARCHAR(30),
    OrderStatus VARCHAR(20),
    ShippingAddress VARCHAR(200),

    FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID)
);

INSERT INTO Orders
(OrderID, CustomerID, OrderDate, TotalAmount, PaymentMethod, OrderStatus, ShippingAddress)
VALUES
(101, 1, '2026-07-21', 250.00, 'Cash', 'Completed', 'Amman'),
(102, 2, '2026-07-22', 120.50, 'Credit Card', 'Pending', 'Irbid'),
(103, 1, '2026-07-23', 75.00, 'Cash', 'Shipped', 'Amman'),
(104, 3, '2026-07-24', 500.00, 'Debit Card', 'Completed', 'Zarqa'),
(105, 4, '2026-07-25', 300.00, 'Credit Card', 'Pending', 'Aqaba');

-----------------------------


CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Category VARCHAR(50),
    Brand VARCHAR(50),
    Description VARCHAR(255),
    Price DECIMAL(10,2) NOT NULL,
    StockQuantity INT NOT NULL,
    Supplier VARCHAR(100),
    CreatedDate DATE,
    Status VARCHAR(20)
);

INSERT INTO Products
(ProductID, ProductName, Category, Brand, Description, Price, StockQuantity, Supplier, CreatedDate, Status)
VALUES
(1, 'Laptop', 'Electronics', 'Dell', '15.6-inch Core i7 Laptop', 850.00, 15, 'Tech Store', '2026-07-21', 'Available'),

(2, 'Wireless Mouse', 'Electronics', 'Logitech', 'Bluetooth Wireless Mouse', 25.00, 100, 'Logitech Jordan', '2026-07-21', 'Available'),

(3, 'Mechanical Keyboard', 'Electronics', 'Redragon', 'RGB Mechanical Keyboard', 65.00, 50, 'Gaming Store', '2026-07-21', 'Available'),

(4, 'Office Chair', 'Furniture', 'IKEA', 'Ergonomic Office Chair', 150.00, 20, 'IKEA Jordan', '2026-07-21', 'Available'),

(5, 'Monitor 24"', 'Electronics', 'Samsung', '24-inch Full HD Monitor', 180.00, 30, 'Samsung', '2026-07-21', 'Out of Stock');

---------------------------

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Phone VARCHAR(20),
    JobTitle VARCHAR(50),
    Salary DECIMAL(10,2),
    HireDate DATE,
    Gender CHAR(1),
    DepartmentID INT,
    Status VARCHAR(20)
);

INSERT INTO Employees
(EmployeeID, FirstName, LastName, Email, Phone, JobTitle, Salary, HireDate, Gender, DepartmentID, Status)
VALUES
(1, 'Omar', 'Mushref', 'omar@gmail.com', '0798982249', 'Software Developer', 1200.00, '2026-01-15', 'M', 1, 'Active'),

(2, 'Sara', 'Ahmad', 'sara@gmail.com', '0791111111', 'HR Officer', 900.00, '2025-09-20', 'F', 2, 'Active'),

(3, 'Ali', 'Khaled', 'ali@gmail.com', '0792222222', 'Accountant', 1000.00, '2024-05-10', 'M', 3, 'Active'),

(4, 'Lina', 'Yousef', 'lina@gmail.com', '0793333333', 'System Administrator', 1400.00, '2023-08-01', 'F', 1, 'Active'),

(5, 'Ahmad', 'Salem', 'ahmad@gmail.com', '0794444444', 'Sales Executive', 850.00, '2026-03-12', 'M', 4, 'Inactive');

