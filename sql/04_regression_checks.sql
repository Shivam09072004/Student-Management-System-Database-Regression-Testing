-- Read-only regression checks for the seeded sample database.
USE student_management_test;

-- Expected seeded totals: 5 students, 3 courses, 5 enrollments.
SELECT
  (SELECT COUNT(*) FROM students) AS student_count,
  (SELECT COUNT(*) FROM courses) AS course_count,
  (SELECT COUNT(*) FROM enrollments) AS enrollment_count;

-- Expected: zero rows (no duplicate normalized emails).
SELECT LOWER(TRIM(email)) AS normalized_email, COUNT(*) AS duplicate_count
FROM students
GROUP BY LOWER(TRIM(email))
HAVING COUNT(*) > 1;

-- Expected: zero rows (no missing required values).
SELECT student_id
FROM students
WHERE first_name IS NULL OR TRIM(first_name) = ''
   OR last_name IS NULL OR TRIM(last_name) = ''
   OR email IS NULL OR TRIM(email) = '';

-- Expected: zero rows (foreign keys prevent orphan enrollments).
SELECT e.enrollment_id
FROM enrollments AS e
LEFT JOIN students AS s ON s.student_id = e.student_id
LEFT JOIN courses AS c ON c.course_id = e.course_id
WHERE s.student_id IS NULL OR c.course_id IS NULL;

-- Expected: one row for Asha Rao; two active course enrollments.
SELECT s.student_id, s.first_name, s.last_name, COUNT(e.enrollment_id) AS active_courses
FROM students AS s
LEFT JOIN enrollments AS e
  ON e.student_id = s.student_id AND e.status = 'Active'
WHERE s.student_id = 1001
GROUP BY s.student_id, s.first_name, s.last_name;
