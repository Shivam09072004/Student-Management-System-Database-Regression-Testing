-- Synthetic sample records for local QA exercises. Run once after 01_schema.sql.
USE student_management_test;

INSERT INTO students (student_id, first_name, last_name, email, phone, date_of_birth) VALUES
  (1001, 'Asha', 'Rao', 'asha.rao@example.test', '555-0101', '2004-03-14'),
  (1002, 'Dev', 'Shah', 'dev.shah@example.test', NULL, '2003-11-02'),
  (1003, 'Mina', 'Patel', 'mina.patel@example.test', '555-0103', NULL),
  (1004, 'Noah', 'Kim', 'noah.kim@example.test', '555-0104', '2004-07-20'),
  (1005, 'Ira', 'Das', 'ira.das@example.test', NULL, NULL);

INSERT INTO courses (course_id, course_code, course_name) VALUES
  (201, 'DB101', 'Database Fundamentals'),
  (202, 'QA201', 'Software Quality Assurance'),
  (203, 'WEB110', 'Web Development');

INSERT INTO enrollments (enrollment_id, student_id, course_id, enrollment_date, status) VALUES
  (3001, 1001, 201, '2026-08-10', 'Active'),
  (3002, 1001, 202, '2026-08-10', 'Active'),
  (3003, 1002, 201, '2026-08-11', 'Active'),
  (3004, 1003, 203, '2026-08-12', 'Completed'),
  (3005, 1004, 202, '2026-08-13', 'Active');
