-- ============================================================
-- EduTrack Data Audit - Related Tables
-- Database: edutrack_v2.sql (students, courses, enrollments)
-- Every query uses at least one JOIN and no subqueries.
-- ============================================================


-- ------------------------------------------------------------
-- INNER JOIN
-- ------------------------------------------------------------

-- Query 1: Every enrollment with student name, course title and completion %
SELECT
    s.name  AS student_name,
    c.title AS course_title,
    e.completion_percentage
FROM enrollments e
INNER JOIN students s ON s.id = e.student_id
INNER JOIN courses  c ON c.id = e.course_id
ORDER BY s.name, c.title;


-- Query 2: Students who passed at least one course, with the course title
-- (one row per passed course)
SELECT
    s.name  AS student_name,
    s.email,
    c.title AS course_title
FROM enrollments e
INNER JOIN students s ON s.id = e.student_id
INNER JOIN courses  c ON c.id = e.course_id
WHERE e.passed = TRUE
ORDER BY s.name, c.title;


-- Query 3: Average completion percentage per instructor, highest to lowest
SELECT
    c.instructor_name,
    ROUND(AVG(e.completion_percentage), 2) AS avg_completion_percentage
FROM courses c
INNER JOIN enrollments e ON e.course_id = c.id
GROUP BY c.instructor_name
ORDER BY avg_completion_percentage DESC;


-- ------------------------------------------------------------
-- LEFT JOIN (detecting missing data)
-- ------------------------------------------------------------

-- Query 4: Students with no enrollments
SELECT
    s.id,
    s.name,
    s.email,
    s.signup_date
FROM students s
LEFT JOIN enrollments e ON e.student_id = s.id
WHERE e.id IS NULL
ORDER BY s.id;


-- Query 5: Courses with no enrollments
SELECT
    c.id,
    c.title,
    c.category,
    c.instructor_name
FROM courses c
LEFT JOIN enrollments e ON e.course_id = c.id
WHERE e.id IS NULL
ORDER BY c.id;


-- ------------------------------------------------------------
-- AGGREGATION ACROSS TABLES
-- ------------------------------------------------------------

-- Query 6: Students enrolled in more than one course
SELECT
    s.name AS student_name,
    COUNT(e.course_id) AS total_courses
FROM students s
INNER JOIN enrollments e ON e.student_id = s.id
GROUP BY s.id, s.name
HAVING COUNT(e.course_id) > 1
ORDER BY total_courses DESC, s.name;


-- Query 7: Total revenue per category, using courses.monthly_fee
-- (each enrollment counts as one monthly fee)
SELECT
    c.category,
    SUM(c.monthly_fee) AS total_revenue
FROM courses c
INNER JOIN enrollments e ON e.course_id = c.id
GROUP BY c.category
ORDER BY total_revenue DESC;


-- Query 8: Number of students enrolled with each instructor
-- DISTINCT: a student taking two courses with one instructor counts once.
-- LEFT JOIN: an instructor with no enrollments would still appear with 0.
SELECT
    c.instructor_name,
    COUNT(DISTINCT e.student_id) AS total_students
FROM courses c
LEFT JOIN enrollments e ON e.course_id = c.id
GROUP BY c.instructor_name
ORDER BY total_students DESC, c.instructor_name;


-- ------------------------------------------------------------
-- DATA INTEGRITY
-- ------------------------------------------------------------

-- Query 9: Enrollments whose student_id matches no student (expected: 0 rows)
SELECT
    e.id AS enrollment_id,
    e.student_id
FROM enrollments e
LEFT JOIN students s ON s.id = e.student_id
WHERE s.id IS NULL;


-- Query 10: Enrollments whose course_id matches no course (expected: 0 rows)
SELECT
    e.id AS enrollment_id,
    e.course_id
FROM enrollments e
LEFT JOIN courses c ON c.id = e.course_id
WHERE c.id IS NULL;
