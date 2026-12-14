-- Run in the student_management_test schema created by 01_schema.sql.

-- 1. Verify a student record by unique email (use to compare with the UI).
SELECT student_id, first_name, last_name, email, phone, date_of_birth
FROM students
WHERE email = 'asha.rao@example.test';

-- 2. Search with a filter and stable ordering.
SELECT student_id, first_name, last_name, email
FROM students
WHERE last_name = 'Rao'
ORDER BY student_id;

-- 3. Join students to enrollments and courses.
SELECT s.student_id, s.first_name, s.last_name, c.course_code, c.course_name, e.status
FROM students AS s
JOIN enrollments AS e ON e.student_id = s.student_id
JOIN courses AS c ON c.course_id = e.course_id
WHERE s.student_id = 1001
ORDER BY c.course_code;

-- 4. Include students with no enrollment (LEFT JOIN behavior).
SELECT s.student_id, s.first_name, s.last_name, c.course_code
FROM students AS s
LEFT JOIN enrollments AS e ON e.student_id = s.student_id
LEFT JOIN courses AS c ON c.course_id = e.course_id
ORDER BY s.student_id, c.course_code;

-- 5. Find duplicate emails in a legacy/imported dataset.
-- The unique constraint should prevent these in the sample schema.
SELECT LOWER(TRIM(email)) AS normalized_email, COUNT(*) AS record_count
FROM students
GROUP BY LOWER(TRIM(email))
HAVING COUNT(*) > 1;

-- 6. Find missing or whitespace-only required values in legacy data.
-- first_name, last_name, and email are NOT NULL in the sample schema.
SELECT student_id, first_name, last_name, email
FROM students
WHERE first_name IS NULL OR TRIM(first_name) = ''
   OR last_name IS NULL OR TRIM(last_name) = ''
   OR email IS NULL OR TRIM(email) = '';

-- 7. Verify that a duplicate registration is rejected by the unique key.
-- Expected: attempting an insert with an existing email returns a duplicate-key error.
-- Do not run this insert in a real or shared database.
-- INSERT INTO students (first_name, last_name, email)
-- VALUES ('Duplicate', 'Check', 'asha.rao@example.test');

-- 8. Check enrollment counts by course.
SELECT c.course_code, c.course_name, COUNT(e.enrollment_id) AS enrollment_count
FROM courses AS c
LEFT JOIN enrollments AS e ON e.course_id = c.course_id
GROUP BY c.course_id, c.course_code, c.course_name
ORDER BY c.course_code;
