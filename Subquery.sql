-- Courses costing more than the average fee
SELECT course_name, fees
FROM courses
WHERE fees > (SELECT AVG(fees) FROM courses);