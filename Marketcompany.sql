create database MarketCo;
use  MarketCo;

-- create table company
create table company(
		companyID int primary key,
        companyName varchar(45),
        street varchar(45),
        city varchar(45),
        state varchar(20),
        zip varbinary(10)
);

-- create table contact
create table contact(
		contactID int primary key,
        companyID int,
        firstName varchar(45),
        lastName varchar(45),
        street varchar(45),
        city varchar(45),
        state varchar(20),
        zip varchar(15),
        isMain boolean,
        email varchar(45),
        phone varchar(15)
);

-- create contactEmployee
create table contactEmployee01(
		contactEmployeeID int primary key,
        contactID int,
        employeeID int,
        contactDate date,
        Descriptionn varchar(100)
);

-- create table employee
create table employee(
		employeeID int primary key,
        FirstName varchar(20),
        lastName varchar(20),
        salary decimal(10,2),
        hireDate date,
        jobTitle varchar(25),
        email varchar(30),
        phone varchar(15)
); 

-- insert value company table 
INSERT INTO Company (CompanyID, CompanyName, State, City, Street, Zip)
VALUES
(1, 'Toll Brothers', 'PA', 'Philadelphia', '123 Market St', '19103'),
(2, 'Urban Outfitters, Inc.', 'PA', 'Philadelphia', '500 Walnut St', '19106');

-- insert value contact table
INSERT INTO Contact (ContactID, CompanyID, FirstName, LastName, Street, City, State, Zip, IsMain, Email, Phone)
VALUES
(101, 1, 'Dianne', 'Connor', '45 Main St', 'Philadelphia', 'PA', '19103', TRUE, 'dianne.connor@toll.com', '215-555-1111'),
(102, 2, 'Jack', 'Lee', '60 Broad St', 'Philadelphia', 'PA', '19106', FALSE, 'jack.lee@urban.com', '215-555-2222');

-- insert value employee table 
INSERT INTO Employee (EmployeeID, FirstName, LastName, Salary, HireDate, JobTitle, Email, Phone)
VALUES
(201, 'Lesley', 'Bland', 60000.00, '2015-03-15', 'Sales Manager', 'lesley.bland@company.com', '215-555-1234'),
(202, 'John', 'Smith', 55000.00, '2016-06-10', 'Account Executive', 'john.smith@company.com', '215-555-5678'),
(203, 'Jack', 'Lee', 70000.00, '2014-07-22', 'Director', 'jack.lee@company.com', '215-555-2222');

-- insert value contactEmploye table 
INSERT INTO contactEmployee01(ContactEmployeeID, contactID, employeeID, contactDate, Descriptionn)
VALUES
(301, 101, 202, '2023-05-12', 'Dianne Connor contacted John Smith regarding project updates'),
(302, 101, 203, '2023-06-01', 'Dianne Connor met Jack Lee about new proposals'),
(303, 102, 201, '2023-07-18', 'Jack Lee discussed partnership with Lesley Bland'); 

-- all table show 
select * from company;
select * from contact;
select * from Employee;
select * from contactEmployee01;

--  4) In the Employee table, the statement that changes Lesley Bland’s phone number to 215-555-8800 
SET SQL_SAFE_UPDATES = 0;
UPDATE Employee 
SET Phone = '215-555-8800' 
WHERE FirstName = 'Lesley' AND LastName = 'Bland';

-- 5) In the Company table, the statement that changes the name of “Urban Outfitters, Inc.” to “Urban Outfitters” . 
update company
set companyName = "Urban outfitters"
WHERE CompanyName = 'Urban Outfitters, Inc.';

-- 6) In ContactEmployee table, the statement that removes Dianne Connor’s contact event with Jack Lee (one statement).
DELETE FROM ContactEmployee01
WHERE ContactEmployeeID = 302;

-- 7) Write the SQL SELECT query that displays the names of the employees that have contacted Toll Brothers (one statement). Run the SQL SELECT query in 
-- MySQL Workbench. Copy the results below as well. 

SELECT DISTINCT E.FirstName, E.LastName
FROM Employee E
JOIN ContactEmployee01 CE ON E.EmployeeID = CE.EmployeeID
JOIN Contact C ON CE.ContactID = C.ContactID
JOIN Company Co ON C.CompanyID = Co.CompanyID
WHERE Co.CompanyName = 'Toll Brothers';


-- 8) What is the significance of “%” and “_” operators in the LIKE statement?
-- % (percent sign) → Matches zero or more characters.
	SELECT * FROM Employee WHERE FirstName LIKE 'J%';
-- _ (underscore) → Matches exactly one character.
	SELECT * FROM Employee WHERE FirstName LIKE 'J_n';
    
-- 9) Explain normalization in the context of databases.
-- Normalization is the process of structuring a database to minimize redundancy and improve data integrity.
-- 1NF (First Normal Form): Eliminate repeating groups, store atomic values only.
-- 2NF (Second Normal Form): No partial dependency (every non-key column depends on the whole primary key).
-- 3NF (Third Normal Form): Remove transitive dependencies (non-key attributes should not depend on other non-key attributes).
-- Benefits: Reduces duplicate data, ensures consistency, improves query performance.

-- 10) What does a join in MySQL mean?
-- A JOIN is used in MySQL to combine rows from two or more tables based on a related column (usually a foreign key).

-- 11) What do you understand about DDL, DCL, and DML in MySQL?

-- DDL (Data Definition Language): Defines database structure.
-- Commands: CREATE, ALTER, DROP, TRUNCATE.
-- DML (Data Manipulation Language): Manages data inside tables.
-- Commands: SELECT, INSERT, UPDATE, DELETE.
-- DCL (Data Control Language): Controls access and permissions.
-- Commands: GRANT, REVOKE.

-- 12) What is the role of the MySQL JOIN clause in a query, and what are some
-- common types of joins? 

-- Role: The JOIN clause retrieves data from multiple tables by matching related columns. It allows combining relational data into a single result set.
-- Common Types of Joins:
-- INNER JOIN: Returns rows with matching values in both tables.
-- LEFT JOIN (LEFT OUTER JOIN): Returns all rows from the left table + matching rows from the right.
-- RIGHT JOIN (RIGHT OUTER JOIN): Returns all rows from the right table + matching rows from the left.
-- FULL OUTER JOIN: Returns all rows when there is a match in either table (not directly supported in MySQL, but can be simulated with UNION).
-- CROSS JOIN: Returns Cartesian product (all combinations).




