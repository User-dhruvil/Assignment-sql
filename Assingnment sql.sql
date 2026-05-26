-- Statement to create the Contact table

CREATE TABLE Contact (
    ContactID INT PRIMARY KEY AUTO_INCREMENT,
    CompanyID INT NOT NULL,
    FirstName VARCHAR(45),
    LastName VARCHAR(45),
    Street VARCHAR(45),
    City VARCHAR(45),
    State VARCHAR(2),
    Zip VARCHAR(10),
    IsMain BOOLEAN,
    Email VARCHAR(45),
    Phone VARCHAR(12),

    CONSTRAINT FK_Contact_Company
    FOREIGN KEY (CompanyID)
    REFERENCES Company(CompanyID)
);

-- Statement to create the Employee table 

CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(45),
    LastName VARCHAR(45),
    Salary DECIMAL(10,2),
    HireDate DATE,
    JobTitle VARCHAR(25),
    Email VARCHAR(45),
    Phone VARCHAR(12)
);

-- Statement to create the ContactEmployee table
-- HINT: Use DATE as the datatype for ContactDate. It allows you to store the
-- date in this format: YYYY-MM-DD (i.e., ‘2014-03-12’ for March 12, 2014).

CREATE TABLE ContactEmployee (
    ContactEmployeeID INT PRIMARY KEY AUTO_INCREMENT,
    ContactID INT NOT NULL,
    EmployeeID INT NOT NULL,
    ContactDate DATE,
    Description VARCHAR(100),

    CONSTRAINT FK_ContactEmployee_Contact
    FOREIGN KEY (ContactID)
    REFERENCES Contact(ContactID),

    CONSTRAINT FK_ContactEmployee_Employee
    FOREIGN KEY (EmployeeID)
    REFERENCES Employee(EmployeeID)
);

-- In the Employee table, the statement that changes Lesley Bland’s phone number
to 215-555-8800

UPDATE Employee
SET Phone = '215-555-8800'
WHERE FirstName = 'Lesley'
AND LastName = 'Bland';

-- In the Company table, the statement that changes the name of “Urban
-- Outfitters, Inc.” to “Urban Outfitters” .

UPDATE Company
SET CompanyName = 'Urban Outfitters'
WHERE CompanyName = 'Urban Outfitters, Inc.';

-- In ContactEmployee table, the statement that removes Dianne Connor’s contact
event with Jack Lee (one statement).
-- HINT: Use the primary key of the ContactEmployee table to specify the correct record to remove.

DELETE FROM ContactEmployee
WHERE ContactEmployeeID = (
    SELECT ContactEmployeeID
    FROM ContactEmployee CE
    JOIN Contact C 
        ON CE.ContactID = C.ContactID
    JOIN Employee E
        ON CE.EmployeeID = E.EmployeeID
    WHERE C.FirstName = 'Dianne'
      AND C.LastName = 'Connor'
      AND E.FirstName = 'Jack'
      AND E.LastName = 'Lee'
);

-- Write the SQL SELECT query that displays the names of the employees that
-- have contacted Toll Brothers (one statement). Run the SQL SELECT query in
-- MySQL Workbench. Copy the results below as well.

SELECT E.FirstName, E.LastName
FROM Employee E
JOIN ContactEmployee CE
    ON E.EmployeeID = CE.EmployeeID
JOIN Contact C
    ON CE.ContactID = C.ContactID
JOIN Company CO
    ON C.CompanyID = CO.CompanyID
WHERE CO.CompanyName = 'Toll Brothers';

-- What is the significance of “%” and “_” operators in the LIKE statement?

In SQL LIKE statements, % and _ are wildcard operators used for pattern matching.

% (percent sign) → Represents zero, one, or many characters
_ (underscore) → Represents exactly one character

-- Explain normalization in the context of databases.

This design avoids repeated information.

Common Normal Forms

1NF (First Normal Form)

Remove repeating groups
Each column contains only atomic (single) values

2NF (Second Normal Form)

Must satisfy 1NF
Remove partial dependency

3NF (Third Normal Form)

Must satisfy 2NF
Remove transitive dependency

BCNF (Boyce-Codd Normal Form)

Stronger version of 3NF
Every determinant should be a candidate key
Simple interview definition

"Normalization is a database design technique used to organize tables and relationships in order to reduce redundancy and improve data integrity."

-- What does a join in MySQL mean? 
"A JOIN in MySQL is used to combine data from multiple tables using a related column so that meaningful information can be retrieved in a single query."

-- What do you understand about DDL, DCL, and DML in MySQL?

Quick comparison
Type	Purpose	                      Commands
DDL	  Defines database structure	  CREATE, ALTER, DROP, TRUNCATE
DML	  Manipulates data	              INSERT, UPDATE, DELETE, SELECT
DCL	  Controls permissions	          GRANT, REVOKE
Interview answer

"DDL is used to create and modify database structures, DML is used to manipulate data in tables, and DCL is used to manage user permissions and access control."

-- What is the role of the MySQL JOIN clause in a query, and what are some
   common types of joins?
   
   Common types of JOINs

1. INNER JOIN

Returns only the matching rows from both tables.
SELECT *
FROM Employee E
INNER JOIN Department D
ON E.DepartmentID = D.DepartmentID;

2. LEFT JOIN (LEFT OUTER JOIN)

Returns all rows from the left table and matching rows from the right table.
If no match exists, NULL values are returned.
SELECT *
FROM Employee E
LEFT JOIN Department D
ON E.DepartmentID = D.DepartmentID;

3. RIGHT JOIN (RIGHT OUTER JOIN)

Returns all rows from the right table and matching rows from the left table.
SELECT *
FROM Employee E
RIGHT JOIN Department D
ON E.DepartmentID = D.DepartmentID;

4. CROSS JOIN

Returns all possible combinations of rows from both tables (Cartesian product).
SELECT *
FROM Employee
CROSS JOIN Department;

5. SELF JOIN

A table joins with itself.
SELECT A.EmployeeName, B.EmployeeName AS Manager
FROM Employee A
JOIN Employee B
ON A.ManagerID = B.EmployeeID;
Interview answer

"The JOIN clause in MySQL combines related data from multiple tables using a common field. Common join types include INNER JOIN, LEFT JOIN, RIGHT JOIN, CROSS JOIN, and SELF JOIN."