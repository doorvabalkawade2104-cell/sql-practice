-- INSERT
INSERT INTO students VALUES (1, 'Aarav', 20, 'Pune');
INSERT INTO students VALUES (2, 'Diya',  22, 'Mumbai');
INSERT INTO students VALUES (3, 'Rohan', 21, 'Pune');

INSERT INTO courses VALUES (101, 'Python', 5000);
INSERT INTO courses VALUES (102, 'SQL',    3000);

INSERT INTO enrollments VALUES (1, 1, 101);
INSERT INTO enrollments VALUES (2, 2, 102);
INSERT INTO enrollments VALUES (3, 3, 101);

-- UPDATE
UPDATE students SET city = 'Delhi' WHERE student_id = 2;

-- DELETE
DELETE FROM students WHERE student_id = 3;