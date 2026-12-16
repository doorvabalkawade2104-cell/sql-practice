-- Create database
CREATE DATABASE school_db;
USE school_db;

-- Create tables
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name       VARCHAR(50) NOT NULL,
    age        INT,
    city       VARCHAR(50)
);

CREATE TABLE courses (
    course_id   INT PRIMARY KEY,
    course_name VARCHAR(50) NOT NULL,
    fees        DECIMAL(8,2)
);

CREATE TABLE enrollments (
    enroll_id  INT PRIMARY KEY,
    student_id INT,
    course_id  INT,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id)  REFERENCES courses(course_id)
);

-- Modify a table
ALTER TABLE students ADD email VARCHAR(100);
ALTER TABLE students DROP COLUMN email;

-- Delete all rows (keeps structure)
TRUNCATE TABLE enrollments;

-- Delete table completely
DROP TABLE enrollments;