### INNER JOIN

## List every enrollment showing student's full name, course title, and completion percentage
SELECT s.name AS student_name, 
c.title AS course_title, 
e.completion_percentage
FROM enrollments e
INNER JOIN students s ON e.student_id = s.id
INNER JOIN courses c ON e.course_id = c.id
ORDER BY s.name, c.title

## Show the name and email of students who have passed at least one course, along with course title they passed
SELECT s.name AS student_name, 
s.email,
c.title AS course_passed
FROM students s
INNER JOIN enrollments e ON s.id = e.student_id
INNER JOIN courses c ON e.course_id = c.id
ORDER BY s.name, c.title

## Calculate the average completion percentage per instructor, ordered from highest to lowest
SELECT c.instructor_name,
ROUND(AVG(e.completion_percentage), 2) AS avg_completion_percentage
FROM enrollments e
INNER JOIN courses c ON e.course_id = c.id
GROUP BY c.instructor_name
ORDER BY avg_completion_percentage DESC

### LEFT JOIN

## Find all students who have no enrollments
SELECT s.id, s.name, s.email, s.signup_date
FROM students s
LEFT JOIN enrollments e
  ON s.id = e.student_id
WHERE e.id IS NULL

## Find all courses that have no enrollments
SELECT c.id, c.title, c.category, c.instructor_name, c.monthly_fee
FROM courses c
LEFT JOIN enrollments e
  ON c.id = e.course_id
WHERE e.id IS NULL


### Aggregation across tables

## Count how many courses each student is enrolled in, show only students enrolled in more than one course
SELECT s.id, s.name, COUNT(e.id) AS course_count
FROM students s
JOIN enrollments e
  ON s.id = e.student_id
GROUP BY s.id, s.name
HAVING COUNT(e.id) > 1

## Calculate total revenue per category using the course price from the courses table (monthly_fee), not the historical payment in enrollments
SELECT c.category, SUM(c.monthly_fee) AS total_revenue
FROM enrollments e
JOIN courses c
  ON e.course_id = c.id
GROUP BY c.category
ORDER BY total_revenue DESC

## Show each instructor alongside the number of students currently enrollment in their courses
SELECT c.instructor_name, COUNT(DISTINCT e.student_id) AS student_count
FROM courses c
JOIN enrollments e
  ON c.id = e.course_id
GROUP BY c.instructor_name
ORDER BY student_count DESC, c.instructor_name

## Check for enrollments where the student_id does not match any existing student (orphaned records)
SELECT e.*
FROM enrollments e
LEFT JOIN students s
  ON e.student_id = s.id
WHERE s.id IS NULL

## Check for enrollments where the course_id does not match any existing course (orphaned records)
SELECT e.*
FROM enrollments e
LEFT JOIN courses c
  ON e.course_id = c.id
WHERE c.id IS NULL