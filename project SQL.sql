CreatE DATABASE LibraryManagementDb;
USE LibraryManagementDb;

CREATE TABLE Members  (
ID INT PRIMARY KEY IDENTITY(1,1),
Name VARCHAR(100),
ContactInfo VARCHAR (30),
MembershipType VARCHAR(20),
RegestrationDate DATE
);
CREATE TABLE Categories(
ID INT PRIMARY KEY IDENTITY(1,1),
Name NVARCHAR(100),
DescriptionC NVARCHAR (500)

);

CREATE TABLE Books(
ID INT PRIMARY KEY IDENTITY(1,1),
Title NVARCHAR(50) NOT NULL,
Author NVARCHAR(50),
Genre NVARCHAR(100),
PublicationYear BIGINT,
AvailabilityStatus BIT,
CategoryID INT,
FOREIGN KEY (CategoryID) REFERENCES Categories(ID)
);

CREATE TABLE MemberBook(
ID INT PRIMARY KEY IDENTITY(1,1),
BorrowingDate DATE,
DueDate DATE,
ReturnDate Date,
MemberID INT,
BookID INT,
FOREIGN KEY (MemberID) REFERENCES Members(ID),
FOREIGN KEY (BookID) REFERENCES Books(ID),
);

CREATE TABLE LibraryStaff(
ID INT PRIMARY KEY IDENTITY(1,1),
Name NVARCHAR(100),
ContactInfo NVARCHAR(30),
AssignedSection NVARCHAR (100),
EmploymentDate DATE
);




CREATE TABLE Reservations(
ID INT PRIMARY KEY IDENTITY(1,1),
MemberID INT,
BookID INT,
ReservationDate DATE,
Status NVARCHAR(20),
FOREIGN KEY (MemberID) REFERENCES Members(ID),
FOREIGN KEY (BookID) REFERENCES Books(ID),

);




INSERT INTO  Categories (Name , DescriptionC)
VALUES
('Science Fiction', 'Science fiction books'),
('Programming', 'Programming books'),
('Science', 'Science books'),
('History', 'History books'),
('Literature', 'Literature books');


INSERT INTO Members
(Name, ContactInfo, MembershipType,RegestrationDate)
VALUES
('Ali', '0791111111', 'Student', '2025-01-01'),
('Sara', '0792222222', 'Teacher', '2024-05-10'),
('Noor', '0793333333', 'Student', '2024-06-05'),
('Khaled', '0794444444', 'Visitor', '2023-09-15'),
('Lina', '0795555555', 'Teacher', '2025-01-01');


INSERT INTO Books
(Title, Author, Genre, PublicationYear, AvailabilityStatus, CategoryID)
VALUES
('Database Fundamentals', 'John Smith', 'Education', 2020, '1', 2),
('SQL for Beginners', 'Jane Doe', 'Education', 2021, '0', 2),
('C# Programming', 'Mark Lee', 'Programming', 2022, '1', 2),
('The Martian', 'Andy Weir', 'Science Fiction', 2011, '0', 1),
('A Brief History of Time', 'Stephen Hawking', 'Science', 1988, '1', 3),
('Dune', 'Frank Herbert', 'Science Fiction', 1965, '1', 1);


INSERT INTO LibraryStaff
(Name, ContactInfo, AssignedSection, EmploymentDate)
VALUES
('Mona', '0781111111', 'Programming', '2020-03-01'),
('Fadi', '0782222222', 'Literature', '2021-07-15'),
('Huda', '0783333333', 'Science', '2019-02-10'),
('Tareq', '0784444444', 'History', '2022-01-05'),
('Reem', '0785555555', 'General', '2023-08-20');


INSERT INTO MemberBook
(MemberID, BookID, BorrowingDate, DueDate, ReturnDate)
VALUES
(1, 2, '2024-01-02', '2024-01-09', '2024-01-08'),
(2, 2, '2024-01-03', '2024-01-10', '2024-01-12'),
(3, 2, '2024-01-05', '2024-01-12', '2024-01-11'),
(4, 2, '2024-01-08', '2024-01-15', NULL),
(1, 3, '2024-02-01', '2024-02-08', '2024-02-07'),
(2, 3, '2024-02-03', '2024-02-10', '2024-02-09'),
(3, 4, '2024-01-06', '2024-01-13', '2024-01-14'),
(5, 5, '2024-03-01', '2024-03-08', NULL);


INSERT INTO Reservations
(MemberID, BookID, ReservationDate, Status)
VALUES
(1, 4, '2024-02-01', 'Completed'),
(2, 1, '2024-02-02', 'Pending'),
(3, 6, '2024-02-03', 'Cancelled'),
(4, 5, '2024-02-04', 'Pending'),
(5, 2, '2024-02-05', 'Completed');



select* 
From Books;

select* 
From Reservations;

select* 
From MemberBook;

select* 
From LibraryStaff;

select* 
From Categories;

Select*
From Members;




-- 1. Retrieve members who registered on 01-01-2025
SELECT *
FROM Members
WHERE RegestrationDate = '2025-01-01';


-- 2. Retrieve all details of Database Fundamentals
SELECT *
FROM Books
WHERE Title = 'Database Fundamentals';


-- 3. Add Email column to Members
Alter Table Members
ADD Email Varchar(200);

Select *
FROM Members;

-- 4. Insert a new member named Omar
Insert Into Members
(Name, ContactInfo, MembershipType,RegestrationDate,Email)
VALUES
('Omar', '9876543210', 'Student', '2024-06-05', 'Omar@gmail.com');


-- 5. Retrieve all members who have made reservations
SELECT DISTINCT Members.*
FROM Members
INNER JOIN Reservations
ON Members.ID = Reservations.MemberID;


-- 6. Retrieve members who borrowed SQL for Beginners
SELECT DISTINCT Members.*
FROM Members
INNER JOIN MemberBook
ON Members.ID = MemberBook.MemberID
INNER JOIN Books
ON MemberBook.BookID = Books.ID
WHERE Books.Title = 'SQL for Beginners';


-- 7. Retrieve members who borrowed and returned C# Programming
SELECT DISTINCT Members.*
FROM Members
INNER JOIN MemberBook
ON Members.ID = MemberBook.MemberID
INNER JOIN Books
ON MemberBook.BookID = Books.ID
WHERE Books.Title = 'C# Programming'
AND MemberBook.ReturnDate IS NOT NULL;


-- 8. Find members who returned books after the due date
SELECT DISTINCT Members.*
FROM Members
INNER JOIN MemberBook
ON Members.ID = MemberBook.MemberID
WHERE MemberBook.ReturnDate > MemberBook.DueDate;


-- 9. Identify books borrowed more than 3 times
SELECT Books.Title, COUNT(*) AS TimesBorrowed
FROM Books
INNER JOIN MemberBook
ON Books.ID = MemberBook.BookID
GROUP BY Books.Title
HAVING COUNT(*) > 3;


-- 10. Find members who borrowed books between 01-01-2024 and 10-01-2024
SELECT DISTINCT Members.*
FROM Members
INNER JOIN MemberBook
ON Members.ID = MemberBook.MemberID
WHERE MemberBook.BorrowingDate
BETWEEN '2024-01-01' AND '2024-01-10';


-- 11. Count total number of books
SELECT COUNT(*) AS TotalBooks
FROM Books;




