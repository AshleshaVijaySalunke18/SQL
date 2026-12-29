--1. Total marks per student 
--Write a query to find total marks obtained by each student. 
SELECT s.student_name, SUM(e.marks) AS total_marks
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
GROUP BY s.student_name;

--2. Average marks per course Find the average marks scored in each course. 
SELECT c.course_name, AVG(e.marks) AS avg_marks
FROM Courses c
JOIN Enrollments e ON c.course_id = e.course_id
GROUP BY c.course_name;

--3. Count of students per city Display the number of students from each city. 
SELECT city, COUNT(*) AS student_count
FROM Students
GROUP BY city;

--4. Courses with average marks > 85 Write a query to find
--courses where the average marks of enrolled students are greater than 85. 
SELECT c.course_name, AVG(e.marks) AS avg_marks
FROM Courses c
JOIN Enrollments e ON c.course_id = e.course_id
GROUP BY c.course_name
HAVING AVG(e.marks) > 85;

--5. Cities with more than 1 student Find cities having more than one student enrolled. 
SELECT city, COUNT(*) AS student_count
FROM Students
GROUP BY city
HAVING COUNT(*) > 1;

--6. Student marks with course names Write a query to display 
--student_name, course_name, and marks for each enrollment. 
SELECT s.student_name, c.course_name, e.marks
FROM Enrollments e
JOIN Students s ON e.student_id = s.student_id
JOIN Courses c ON e.course_id = c.course_id;

--7. Top scorer per course Find the student(s) with the highest marks in each course. 
SELECT c.course_name, s.student_name, e.marks
FROM Enrollments e
JOIN Students s ON e.student_id = s.student_id
JOIN Courses c ON e.course_id = c.course_id
WHERE e.marks = (SELECT MAX(marks)FROM Enrollments
WHERE course_id = c.course_id);

--8. Students not enrolled in a course Find the names of students
--who are not enrolled in the 'SQL' course. 
SELECT student_name
FROM Students
WHERE student_id NOT IN (
    SELECT e.student_id
    FROM Enrollments e
    JOIN Courses c ON e.course_id = c.course_id
    WHERE c.course_name = 'SQL'
);

--9. Total credits per student Show each student’s name and the total
--credits of courses they have enrolled in. 
SELECT s.student_name, SUM(c.credits) AS total_credits
FROM Enrollments e
JOIN Students s ON e.student_id = s.student_id
JOIN Courses c ON e.course_id = c.course_id
GROUP BY s.student_name;

--10. List students enrolled in the 'Python' course along with their city 
--Write a query to display the student_name and city of all students who are
--enrolled in the 'Python' course.
SELECT s.student_name, s.city
FROM Enrollments e
JOIN Students s ON e.student_id = s.student_id
JOIN Courses c ON e.course_id = c.course_id
WHERE c.course_name = 'Python';
