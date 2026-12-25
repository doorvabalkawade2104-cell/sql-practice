-- Q1. Create a database and two tables in it.


CREATE DATABASE CompanyDB;

USE CompanyDB;

CREATE TABLE Employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    City VARCHAR(30),
    bdate DATE
);

CREATE TABLE Investor (
    inv_no INT PRIMARY KEY,
    inv_name VARCHAR(50),
    inv_date DATE,
    inv_amt DECIMAL(10,2),
    emp_id INT
);


-- Q2. Insert at least 5 rows into the Employee and Investor tables.

INSERT INTO Employee VALUES
(1, 'Amit', 'Pune', '2000-05-12'),
(2, 'Rahul', 'Mumbai', '1998-08-15'),
(3, 'Priya', 'Nashik', '2001-02-20'),
(4, 'Sneha', 'Delhi', '1999-11-10'),
(5, 'Neha', 'Nagpur', '2002-06-25');

INSERT INTO Investor VALUES
(101, 'Raj', '2025-01-10', 50000, 1),
(102, 'Kiran', '2025-02-15', 75000, 2),
(103, 'Meena', '2025-03-20', 60000, 3),
(104, 'Asha', '2025-04-12', 90000, 4),
(105, 'Rohan', '2025-05-18', 80000, 5);


-- Q3. Display all the information in the Employee table.

SELECT * FROM Employee;


-- Q4. Add columns Age and Salary to Employee table.
-- Apply CHECK constraints (Age <= 50 and Salary >= 10000).

ALTER TABLE Employee
ADD Age INT,
ADD Salary DECIMAL(10,2),
ADD CONSTRAINT chk_age CHECK (Age <= 50),
ADD CONSTRAINT chk_salary CHECK (Salary >= 10000);


-- Q5. Add a column Age to the Investor table.

ALTER TABLE Investor
ADD Age INT;


-- Q6. Change the datatype of inv_name from VARCHAR to TEXT in Investor table.

ALTER TABLE Investor
MODIFY inv_name TEXT;


-- Q7. Change the name of column emp_id to E_id in Employee table.

ALTER TABLE Employee
RENAME COLUMN emp_id TO E_id;


-- Q8. Update the city of emp_id 4 to Nagpur.

UPDATE Employee
SET City = 'Nagpur'
WHERE E_id = 4;


-- Q9. Delete one record from the Investor table.

DELETE FROM Investor
WHERE inv_no = 105;


-- Q10. Drop the column Age from the Investor table.

ALTER TABLE Investor
DROP COLUMN Age;


-- Q11. Drop the CHECK constraint on Age column from Employee table.

ALTER TABLE Employee
DROP CHECK chk_age;


-- Q12. Create a foreign key constraint between Employee and Investor tables.

ALTER TABLE Investor
ADD CONSTRAINT fk_employee
FOREIGN KEY (emp_id)
REFERENCES Employee(E_id);


-- Q13. Display any 4 columns from the Investor table.

SELECT inv_no, inv_name, inv_date, inv_amt
FROM Investor;


-- Q14. Rename a table.

RENAME TABLE Investor TO Investor_Details;

-- For truncate 
ALTER TABLE Investor_Details
DROP FOREIGN KEY fk_employee;

-- Q15. Delete all records using the TRUNCATE command.

TRUNCATE TABLE Investor_Details;

TRUNCATE TABLE Employee;


-- Q16. Drop both tables from the database.

DROP TABLE Investor_Details;

DROP TABLE Employee;