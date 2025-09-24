DROP TABLE IF EXISTS StudentEnrollments;

CREATE TABLE StudentEnrollments (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    course_id VARCHAR(10) NOT NULL,
    enrollment_date DATE NOT NULL
) ENGINE=InnoDB;

INSERT INTO StudentEnrollments (student_id, student_name, course_id, enrollment_date) VALUES
(1, 'Ashish', 'CSE101', '2024-06-01'),
(2, 'Smaran', 'CSE102', '2024-06-01'),
(3, 'Vaibhav', 'CSE103', '2024-06-01');

SELECT * FROM StudentEnrollments;

-- Part A: Deadlock Simulation
-- Session 1
-- START TRANSACTION;
-- UPDATE StudentEnrollments SET enrollment_date='2024-07-01' WHERE student_id=1;
-- UPDATE StudentEnrollments SET enrollment_date='2024-07-02' WHERE student_id=2;
-- COMMIT;

-- Session 2
-- START TRANSACTION;
-- UPDATE StudentEnrollments SET enrollment_date='2024-07-03' WHERE student_id=2;
-- UPDATE StudentEnrollments SET enrollment_date='2024-07-04' WHERE student_id=1;
-- COMMIT;

-- Part B: MVCC Simulation
START TRANSACTION;
SELECT enrollment_date FROM StudentEnrollments WHERE student_id=1;
-- In another session:
-- START TRANSACTION;
-- UPDATE StudentEnrollments SET enrollment_date='2024-07-10' WHERE student_id=1;
-- COMMIT;
-- Back in first transaction:
SELECT enrollment_date FROM StudentEnrollments WHERE student_id=1;
COMMIT;

-- Part C: Behavior With and Without MVCC
-- With locking
START TRANSACTION;
SELECT enrollment_date FROM StudentEnrollments WHERE student_id=1 FOR UPDATE;
-- In another session, this update will block until commit
-- UPDATE StudentEnrollments SET enrollment_date='2024-08-01' WHERE student_id=1;
COMMIT;

-- With MVCC
SET TRANSACTION ISOLATION LEVEL REPEATABLE READ;
START TRANSACTION;
SELECT enrollment_date FROM StudentEnrollments WHERE student_id=1;
-- In another session:
-- UPDATE StudentEnrollments SET enrollment_date='2024-08-10' WHERE student_id=1;
-- COMMIT;
-- Back in first transaction:
SELECT enrollment_date FROM StudentEnrollments WHERE student_id=1;
COMMIT;
