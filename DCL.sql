GRANT SELECT, INSERT ON school_db.students TO 'teacher'@'localhost';
REVOKE INSERT ON school_db.students FROM 'teacher'@'localhost';