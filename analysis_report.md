# EduTrack Data Audit: Related Tables

## Entity-relationship diagram

![ER diagram](diagram.png)

- **students to enrollments (1:n):** one student can have many enrollments. `enrollments.student_id` references `students.id`.
- **courses to enrollments (1:n):** one course can have many enrollments. `enrollments.course_id` references `courses.id`.
- **students to courses (n:m):** a student can take many courses and a course can have many students. `enrollments` is the table that connects them.

## Q1 — Every enrollment with student name, course title and completion percentage

Result: _to fill in_

## Q2 — Students who passed at least one course (name, email, course title)

Result: _to fill in_

## Q3 — Average completion percentage per instructor, highest to lowest

Result: _to fill in_

## Q4 — Students with no enrollments

Result: _to fill in_

## Q5 — Courses with no enrollments

Result: _to fill in_

## Q6 — Students enrolled in more than one course, with the number of courses

Result: _to fill in_

## Q7 — Total revenue per category, using monthly_fee from courses

Result: _to fill in_

## Q8 — Number of students enrolled per instructor

Result: _to fill in_

## Q9 — Enrollments whose student_id matches no student

Result: _to fill in_

## Q10 — Enrollments whose course_id matches no course

Result: _to fill in_
