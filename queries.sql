-- Student Database: sample queries
USE student_db;

-- 1. See all students
SELECT * FROM students;

-- 2. Students from Surat
SELECT first_name, last_name FROM students
WHERE city = 'Surat';

-- 3. Students sorted by age, oldest first
SELECT * FROM students
ORDER BY age DESC;

-- 4. Each student with their course and marks (JOIN)
SELECT s.first_name, c.course_name, e.marks
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id;

-- 5. Average marks per course (GROUP BY)
SELECT c.course_name, AVG(e.marks) AS average_marks
FROM enrollments e
JOIN courses c ON e.course_id = c.course_id
GROUP BY c.course_name;

-- 6. Students who scored above 80
SELECT s.first_name, e.marks
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
WHERE e.marks > 80
ORDER BY e.marks DESC;

-- 7. Number of students enrolled in each course
SELECT c.course_name, COUNT(e.student_id) AS total_students
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_name;

-- 8. Update a student's city
UPDATE students SET city = 'Mumbai' WHERE student_id = 5;

-- 9. Delete one enrollment
DELETE FROM enrollments WHERE enrollment_id = 9;
