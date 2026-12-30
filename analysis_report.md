# EduTrack Data Audit - Analysis Report

**Database:** `edutrack_v2.sql` (8 students, 7 courses, 16 enrollments)
**Queries:** see [`queries.sql`](./queries.sql)

## Summary for the Operations Lead

| Question | Answer |
|---|---|
| Students in more than one course | 7 of the 8 students; Emily Watson and Lucia Fernandes have the most (3 each) |
| Courses with no enrollments | 1: Email Campaigns |
| Best average completion by instructor | Marta López, 66.14% |
| Students who passed at least one course | 4: Emily Watson, Klaus Weber, Marco Rossi, Priya Sharma |
| Orphaned enrollments | None |
| Category with the most revenue | Programming, 409.93 |

## Entity-relationship diagram

![ER diagram](diagram.png)

- **students to enrollments (1:n):** one student can have many enrollments. `enrollments.student_id` references `students.id`.
- **courses to enrollments (1:n):** one course can have many enrollments. `enrollments.course_id` references `courses.id`.
- **students to courses (n:m):** a student can take many courses and a course can have many students. `enrollments` is the table that connects them.

---

## INNER JOIN

### Query 1 - All enrollments with student, course and completion

| Student | Course | Completion % |
|---|---|---:|
| Emily Watson | Advanced Python | 40 |
| Emily Watson | Intro to Python | 85 |
| Emily Watson | Web Design Basics | 60 |
| Klaus Weber | Data Analysis with SQL | 78 |
| Klaus Weber | Intro to Python | 92 |
| Lucia Fernandes | Advanced Python | 0 |
| Lucia Fernandes | Digital Marketing 101 | 3 |
| Lucia Fernandes | Web Design Basics | 5 |
| Marco Rossi | Advanced Python | 95 |
| Marco Rossi | Intro to Python | 88 |
| Pierre Dubois | Data Analysis with SQL | 20 |
| Pierre Dubois | UI/UX Fundamentals | 0 |
| Priya Sharma | Digital Marketing 101 | 70 |
| Priya Sharma | Intro to Python | 55 |
| Yuki Nakamura | Data Analysis with SQL | 45 |
| Yuki Nakamura | UI/UX Fundamentals | 0 |

16 rows. Every enrollment has a matching student and course.

### Query 2 - Students who passed at least one course

| Student | Email | Course passed |
|---|---|---|
| Emily Watson | emily.watson@student.edutrack.com | Intro to Python |
| Klaus Weber | klaus.weber@student.edutrack.com | Data Analysis with SQL |
| Klaus Weber | klaus.weber@student.edutrack.com | Intro to Python |
| Marco Rossi | marco.rossi@student.edutrack.com | Advanced Python |
| Marco Rossi | marco.rossi@student.edutrack.com | Intro to Python |
| Priya Sharma | priya.sharma@student.edutrack.com | Digital Marketing 101 |

6 passed courses across 4 students.

### Query 3 - Average completion percentage per instructor

| Instructor | Average completion % |
|---|---:|
| Marta López | 66.14 |
| Carlos Vega | 40.00 |
| Lucia Prades | 36.50 |
| Pending assignment | 0.00 |

"Pending assignment" is a placeholder, not a person. It belongs to UI/UX Fundamentals, where both students are still at 0%.

---

## LEFT JOIN (missing data)

### Query 4 - Students with no enrollments

| ID | Student | Email | Signup date |
|---:|---|---|---|
| 8 | Giulia Romano | giulia.romano@student.edutrack.com | 2024-05-07 |

### Query 5 - Courses with no enrollments

| ID | Course | Category | Instructor |
|---:|---|---|---|
| 7 | Email Campaigns | Marketing | Lucia Prades |

This is the only candidate for archiving.

---

## Aggregation across tables

### Query 6 - Students enrolled in more than one course

| Student | Courses |
|---|---:|
| Emily Watson | 3 |
| Lucia Fernandes | 3 |
| Klaus Weber | 2 |
| Marco Rossi | 2 |
| Pierre Dubois | 2 |
| Priya Sharma | 2 |
| Yuki Nakamura | 2 |

### Query 7 - Total revenue per category

| Category | Total revenue |
|---|---:|
| Programming | 409.93 |
| Data | 179.97 |
| Design | 169.96 |
| Marketing | 59.98 |

Uses `courses.monthly_fee`, counting one monthly fee per enrollment.

### Query 8 - Students enrolled per instructor

| Instructor | Students |
|---|---:|
| Marta López | 6 |
| Carlos Vega | 3 |
| Lucia Prades | 2 |
| Pending assignment | 2 |

Each student is counted once per instructor, even when taking two of that instructor's courses.

---

## Data integrity

### Query 9 - Enrollments with a missing student

**0 rows.** No orphaned records.

### Query 10 - Enrollments with a missing course

**0 rows.** No orphaned records.

The foreign keys on `enrollments` stop orphaned records from being created, so this is the expected result.
