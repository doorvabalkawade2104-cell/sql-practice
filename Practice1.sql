-- PRACTICAL 2
-- Implementation of Different Types of Functions with Suitable Examples


-- Q1. Create a database and Employee table with the given schema.

CREATE DATABASE CompanyDB;

USE CompanyDB;

CREATE TABLE EMPLOYEE (
    Emp_no INT PRIMARY KEY,
    E_name VARCHAR(50),
    E_address VARCHAR(100),
    E_ph_no VARCHAR(15),
    Dept_no INT,
    Dept_name VARCHAR(30),
    Job_id INT,
    Designation VARCHAR(30),
    Salary DECIMAL(10,2),
    Joining_date DATE
);


-- Insert sample records into Employee table.

INSERT INTO EMPLOYEE VALUES
(1, 'SMITH', 'Pune', '9876543210', 20, 'IT', 101, 'CLERK', 8000, '1980-12-17'),
(2, 'ALLEN', 'Mumbai', '9876543211', 30, 'SALES', 102, 'SALESMAN', 16000, '1981-05-01'),
(3, 'WARD', 'Nashik', '9876543212', 30, 'SALES', 103, 'SALESMAN', 12500, '1981-12-03'),
(4, 'JONES', 'Nagpur', '9876543213', 20, 'IT', 104, 'MANAGER', 29750, '1981-12-17'),
(5, 'MARTIN', 'Pune', '9876543214', 30, 'SALES', 105, 'SALESMAN', 12500, '1981-09-28'),
(6, 'BLAKE', 'Mumbai', '9876543215', 30, 'SALES', 106, 'MANAGER', 28500, '1981-05-01'),
(7, 'CLARK', 'Delhi', '9876543216', 10, 'ACCOUNTING', 107, 'MANAGER', 24500, '1981-06-09'),
(8, 'SCOTT', 'Pune', '9876543217', 20, 'IT', 108, 'ANALYST', 30000, '1982-12-09'),
(9, 'KING', 'Mumbai', '9876543218', 10, 'ACCOUNTING', 109, 'PRESIDENT', 50000, '1981-11-17'),
(10, 'TURNER', 'Nashik', '9876543219', 30, 'SALES', 110, 'SALESMAN', 15000, '1981-09-08'),
(11, 'ADAMS', 'Pune', '9876543220', 20, 'IT', 111, 'CLERK', 11000, '1983-01-12'),
(12, 'JAMES', 'Delhi', '9876543221', 30, 'SALES', 112, 'CLERK', 9500, '1981-12-03'),
(13, 'FORD', 'Mumbai', '9876543222', 20, 'IT', 113, 'ANALYST', 30000, '1981-12-03'),
(14, 'MILLER', 'Pune', '9876543223', 10, 'ACCOUNTING', 114, 'CLERK', 13000, '1982-01-23');


-- Q2. List the E_no, E_name and Salary of all employees working as MANAGER.

SELECT Emp_no, E_name, Salary
FROM EMPLOYEE
WHERE Designation = 'MANAGER';


-- Q3. Display all details of employees whose salary is more than 10000.

SELECT *
FROM EMPLOYEE
WHERE Salary > 10000;


-- Q4. List employees in ascending order of Designations
-- who joined after 1981.

SELECT *
FROM EMPLOYEE
WHERE YEAR(Joining_date) > 1981
ORDER BY Designation ASC;


-- Q5. List employees along with their Experience and Daily Salary.

SELECT
    Emp_no,
    E_name,
    TIMESTAMPDIFF(YEAR, Joining_date, CURDATE()) AS Experience,
    ROUND(Salary / 30, 2) AS Daily_Salary
FROM EMPLOYEE;


-- Q6. List employees who are either CLERK or ANALYST.

SELECT *
FROM EMPLOYEE
WHERE Designation IN ('CLERK', 'ANALYST');


-- Q7. List employees who joined on 1-MAY-1981, 3-DEC-1981,
-- 17-DEC-1981 or 19-JAN-1980.

SELECT *
FROM EMPLOYEE
WHERE Joining_date IN (
    '1981-05-01',
    '1981-12-03',
    '1981-12-17',
    '1980-01-19'
);


-- Q8. List employees who are working for Dept_no 10 or 20.

SELECT *
FROM EMPLOYEE
WHERE Dept_no IN (10, 20);


-- Q9. Display the names of employees that start with 'S'.

SELECT E_name
FROM EMPLOYEE
WHERE E_name LIKE 'S%';


-- Q10. Find the highest salary and return the highest salary.

SELECT MAX(Salary) AS Highest_Salary
FROM EMPLOYEE;


-- Q11. Display employee name and first five characters of the name
-- starting with 'H'.

SELECT E_name, LEFT(E_name, 5) AS First_Five_Characters
FROM EMPLOYEE
WHERE E_name LIKE 'H%';


-- Q12. List all employees except PRESIDENT and MGR
-- in ascending order of salaries.

SELECT *
FROM EMPLOYEE
WHERE Designation NOT IN ('PRESIDENT', 'MGR')
ORDER BY Salary ASC;


-- Q13. Display minimum and maximum salary and experience of employees.

SELECT
    MIN(Salary) AS Minimum_Salary,
    MAX(Salary) AS Maximum_Salary,
    MIN(TIMESTAMPDIFF(YEAR, Joining_date, CURDATE())) AS Minimum_Experience,
    MAX(TIMESTAMPDIFF(YEAR, Joining_date, CURDATE())) AS Maximum_Experience
FROM EMPLOYEE;


-- Q14. Display the total salary of all employees.

SELECT SUM(Salary) AS Total_Salary
FROM EMPLOYEE;


-- Q15. Display the average salary of employees working in IT department.

SELECT AVG(Salary) AS Average_Salary
FROM EMPLOYEE
WHERE Dept_name = 'IT';


-- Q16. Display the distinct salary of employees.

SELECT DISTINCT Salary
FROM EMPLOYEE;


-- Q17. Drop the database.

DROP DATABASE CompanyDB;