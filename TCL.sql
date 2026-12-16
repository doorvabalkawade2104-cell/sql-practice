START TRANSACTION;

INSERT INTO students VALUES (4, 'Meera', 23, 'Nagpur');
SAVEPOINT sp1;

UPDATE students SET age = 25 WHERE student_id = 4;

ROLLBACK TO sp1;   -- undo the update only
COMMIT;            -- save the insert