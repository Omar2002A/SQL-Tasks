CREATE TABLE Users (
    UserID INT PRIMARY KEY,
    UserName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL,
    Password VARCHAR(50) NOT NULL
);

CREATE TABLE Profiles (
    ProfileID INT PRIMARY KEY,
    UserID INT NOT NULL,
    FullName VARCHAR(100) NOT NULL,
    Phone VARCHAR(20),
    Bio VARCHAR(200),

    FOREIGN KEY (UserID)
        REFERENCES Users(UserID)
        ON DELETE CASCADE
);

CREATE TABLE Messages (
    MessageID INT PRIMARY KEY,
    SenderID INT NOT NULL,
    ReceiverID INT NOT NULL,
    MessageText VARCHAR(300) NOT NULL,
    MessageDate DATE NOT NULL,

    FOREIGN KEY (SenderID)
        REFERENCES Users(UserID)
        ON DELETE NO ACTION,

    FOREIGN KEY (ReceiverID)
        REFERENCES Users(UserID)
        ON DELETE NO ACTION,

    CHECK (SenderID <> ReceiverID)
);

CREATE TABLE Services (
    ServiceID INT PRIMARY KEY,
    ServiceName VARCHAR(50) NOT NULL,
    Price DECIMAL(6,2) NOT NULL,

    CHECK (Price >= 0)
);

CREATE TABLE Purchases (
    PurchaseID INT PRIMARY KEY,
    UserID INT NOT NULL,
    ServiceID INT NOT NULL,
    PurchaseDate DATE NOT NULL,

    FOREIGN KEY (UserID)
        REFERENCES Users(UserID)
        ON DELETE CASCADE,

    FOREIGN KEY (ServiceID)
        REFERENCES Services(ServiceID)
        ON DELETE CASCADE,

    UNIQUE (UserID, ServiceID)
);

CREATE TABLE Payments (
    PaymentID INT PRIMARY KEY,
    PurchaseID INT NOT NULL,
    Amount DECIMAL(6,2) NOT NULL,
    PaymentDate DATE NOT NULL,
    PaymentMethod VARCHAR(20) NOT NULL,

    FOREIGN KEY (PurchaseID)
        REFERENCES Purchases(PurchaseID)
        ON DELETE CASCADE,

    CHECK (Amount > 0)
);

INSERT INTO Users (UserID, UserName, Email, Password)
VALUES
(1, 'Omar', 'omar@gmail.com', '1234'),
(2, 'Ahmad', 'ahmad@gmail.com', '1234'),
(3, 'Sara', 'sara@gmail.com', '1234'),
(4, 'Lina', 'lina@gmail.com', '1234'),
(5, 'Yazan', 'yazan@gmail.com', '1234'),
(6, 'Dana', 'dana@gmail.com', '1234');

INSERT INTO Profiles
(ProfileID, UserID, FullName, Phone, Bio)
VALUES
(1, 1, 'Omar Mushref', '0791111111', 'Computer Engineer'),
(2, 2, 'Ahmad Ali', '0792222222', 'Backend Developer'),
(3, 3, 'Sara Khaled', '0793333333', 'Designer'),
(4, 4, 'Lina Sami', '0794444444', 'Frontend Developer'),
(5, 5, 'Yazan Fadi', '0795555555', 'Mobile Developer'),
(6, 6, 'Dana Mohammad', '0796666666', 'Student');

INSERT INTO Messages
(MessageID, SenderID, ReceiverID, MessageText, MessageDate)
VALUES
(1, 1, 2, 'Hello Ahmad', '2026-07-01'),
(2, 2, 1, 'Hello Omar', '2026-07-02'),
(3, 3, 4, 'How are you?', '2026-07-03'),
(4, 4, 3, 'I am fine', '2026-07-04'),
(5, 5, 6, 'Good morning', '2026-07-05'),
(6, 6, 5, 'Good morning Yazan', '2026-07-06');

INSERT INTO Services
(ServiceID, ServiceName, Price)
VALUES
(1, 'Premium Messages', 10.00),
(2, 'Video Calls', 15.00),
(3, 'Cloud Storage', 20.00),
(4, 'Custom Themes', 5.00),
(5, 'Message Backup', 8.00),
(6, 'Business Account', 25.00);

INSERT INTO Purchases
(PurchaseID, UserID, ServiceID, PurchaseDate)
VALUES
(1, 1, 1, '2026-07-10'),
(2, 2, 2, '2026-07-11'),
(3, 3, 3, '2026-07-12'),
(4, 4, 4, '2026-07-13'),
(5, 5, 5, '2026-07-14'),
(6, 6, 6, '2026-07-15');

INSERT INTO Payments
(PaymentID, PurchaseID, Amount, PaymentDate, PaymentMethod)
VALUES
(1, 1, 10.00, '2026-07-10', 'Cash'),
(2, 2, 15.00, '2026-07-11', 'Credit Card'),
(3, 3, 20.00, '2026-07-12', 'Cash'),
(4, 4, 5.00, '2026-07-13', 'Debit Card'),
(5, 5, 8.00, '2026-07-14', 'Cash'),
(6, 6, 25.00, '2026-07-15', 'Credit Card');


UPDATE Users
SET UserName = 'Omar M'
WHERE UserID = 1;

UPDATE Users
SET Email = 'ahmadali@gmail.com'
WHERE UserID = 2;



UPDATE Profiles
SET Phone = '0799999999'
WHERE ProfileID = 1;

UPDATE Profiles
SET Bio = 'Senior Backend Developer'
WHERE ProfileID = 2;



UPDATE Messages
SET MessageText = 'Hello Ahmad, how are you?'
WHERE MessageID = 1;

UPDATE Messages
SET MessageDate = '2026-07-20'
WHERE MessageID = 2;



UPDATE Services
SET Price = 12.00
WHERE ServiceID = 1;

UPDATE Services
SET ServiceName = 'HD Video Calls'
WHERE ServiceID = 2;



UPDATE Purchases
SET PurchaseDate = '2026-07-18'
WHERE PurchaseID = 1;

UPDATE Purchases
SET ServiceID = 3
WHERE PurchaseID = 2;



UPDATE Payments
SET Amount = 12.00
WHERE PaymentID = 1;

UPDATE Payments
SET PaymentMethod = 'Cash'
WHERE PaymentID = 2;


DELETE FROM Payments
WHERE PaymentID IN (5, 6);



DELETE FROM Purchases
WHERE PurchaseID IN (5, 6);



DELETE FROM Messages
WHERE MessageID IN (5, 6);



DELETE FROM Profiles
WHERE ProfileID IN (5, 6);



DELETE FROM Services
WHERE ServiceID IN (5, 6);



DELETE FROM Users
WHERE UserID IN (5, 6);

EXEC sp_rename 'Users', 'AppUsers';

EXEC sp_rename 'Messages', 'ChatMessages';

EXEC sp_rename
    'Profiles.Bio',
    'AboutUser',
    'COLUMN';

ALTER TABLE Profiles
ALTER COLUMN AboutUser VARCHAR(300);

EXEC sp_rename 'Services.ServiceName',
               'ServiceTitle',
               'COLUMN';

ALTER TABLE Services
ALTER COLUMN ServiceTitle VARCHAR(100);