
// ==========================================
// PRACTICAL 1: UNIVERSITY COURSE MANAGEMENT
// ==========================================

// Create Students
CREATE (:Student {name: 'Arun', age: 20});
CREATE (:Student {name: 'Bala', age: 21});

// Create Courses
CREATE (:Course {name: 'CSE'});
CREATE (:Course {name: 'IT'});

// Create Professor
CREATE (:Professor {name: 'Dr. Smith'});


// Create Student Enrollment Relationships

// Arun enrolled in CSE
MATCH (s:Student {name: 'Arun'}), (c:Course {name: 'CSE'})
CREATE (s)-[:ENROLLED_IN]->(c);

// Bala enrolled in IT
MATCH (s:Student {name: 'Bala'}), (c:Course {name: 'IT'})
CREATE (s)-[:ENROLLED_IN]->(c);


// Create Professor Teaching Relationships

// Dr. Smith teaches CSE and IT
MATCH (p:Professor {name: 'Dr. Smith'}), (c:Course)
CREATE (p)-[:TEACHES]->(c);


// ==========================================
// EXECUTE THE FOLLOWING QUERIES
// ==========================================

// Q1. Find all students and the courses they are enrolled in

MATCH (s:Student)-[:ENROLLED_IN]->(c:Course)
RETURN s.name AS Student_Name, c.name AS Course_Name;


// Q2. Find which courses are taught by Dr. Smith

MATCH (p:Professor {name: 'Dr. Smith'})-[:TEACHES]->(c:Course)
RETURN c.name AS Course_Name;


// Q3. Find all students who are enrolled in a course taught by Dr. Smith

MATCH (s:Student)-[:ENROLLED_IN]->(c:Course)<-[:TEACHES]-(p:Professor {name: 'Dr. Smith'})
RETURN s.name AS Student_Name;


// Q4. Find which course Bala enrolled in

MATCH (s:Student {name: 'Bala'})-[:ENROLLED_IN]->(c:Course)
RETURN c.name AS Course_Name;


// Q5. Find all students enrolled in CSE

MATCH (s:Student)-[:ENROLLED_IN]->(c:Course {name: 'CSE'})
RETURN s.name AS Student_Name;


// Q6. Find all students enrolled in IT

MATCH (s:Student)-[:ENROLLED_IN]->(c:Course {name: 'IT'})
RETURN s.name AS Student_Name;


// Q7. Find professor teaching Aruns course


MATCH (s:Student {name: 'Arun'})-[:ENROLLED_IN]->(c:Course)<-[:TEACHES]-(p:Professor)
RETURN p.name AS Professor_Name, c.name AS Course_Name;


// Q8. Show complete system details

MATCH (s:Student)-[:ENROLLED_IN]->(c:Course)<-[:TEACHES]-(p:Professor)
RETURN s, c, p;


// Q9. List all students


MATCH (s:Student)
RETURN s;


// Q10. Drop Database neo4j

// Execute separately in Neo4j Browser:
// :use system
// DROP DATABASE neo4j IF EXISTS;
