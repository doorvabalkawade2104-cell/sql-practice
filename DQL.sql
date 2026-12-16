-- Basic select
SELECT * FROM students;
SELECT name, city FROM students;

-- Filtering
SELECT * FROM students WHERE city = 'Pune';
SELECT * FROM students WHERE age BETWEEN 20 AND 22;
SELECT * FROM students WHERE name LIKE 'A%';

-- Sorting and limiting
SELECT * FROM students ORDER BY age DESC;
SELECT * FROM students LIMIT 2;

-- Aggregate functions
SELECT COUNT(*) FROM students;
SELECT AVG(fees), MAX(fees), MIN(fees) FROM courses;

-- Group by and having
SELECT city, COUNT(*) AS total
FROM students
GROUP BY city
HAVING COUNT(*) > 1;