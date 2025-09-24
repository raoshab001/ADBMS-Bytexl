DROP TABLE IF EXISTS StudentEnrollments;

CREATE TABLE StudentEnrollments (
    enrollment_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    course_id VARCHAR(10) NOT NULL,
    enrollment_date DATE NOT NULL,
    UNIQUE KEY unique_enrollment (student_name, course_id)
);

START TRANSACTION;
INSERT INTO StudentEnrollments (enrollment_id, student_name, course_id, enrollment_date) VALUES
(1, 'Ashish', 'CSE101', '2024-07-01'),
(2, 'Smaran', 'CSE102', '2024-07-01'),
(3, 'Vaibhav', 'CSE101', '2024-07-01');
COMMIT;

SELECT * FROM StudentEnrollments;

START TRANSACTION;
SELECT * FROM StudentEnrollments WHERE student_name='Ashish' AND course_id='CSE101' FOR UPDATE;

ROLLBACK;

SELECT * FROM StudentEnrollments;

START TRANSACTION;
UPDATE StudentEnrollments SET enrollment_date='2024-07-02' WHERE student_name='Ashish' AND course_id='CSE101' FOR UPDATE;
COMMIT;

START TRANSACTION;
UPDATE StudentEnrollments SET enrollment_date='2024-07-03' WHERE student_name='Ashish' AND course_id='CSE101' FOR UPDATE;
COMMIT;

SELECT * FROM StudentEnrollments;
