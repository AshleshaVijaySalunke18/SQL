-- ====================================
-- 1. Create Students Table
-- ====================================
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50) NOT NULL,
    city VARCHAR(50),
    age INT
);

-- Insert sample data into Students
INSERT INTO Students (student_id, student_name, city, age) VALUES
(1, 'Alice', 'Delhi', 20),
(2, 'Bob', 'Mumbai', 22),
(3, 'Charlie', 'Delhi', 21),
(4, 'Diana', 'Pune', 23);

-- ====================================
-- 2. Create Courses Table
-- ====================================
CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50) NOT NULL,
    credits INT
);

-- Insert sample data into Courses
INSERT INTO Courses (course_id, course_name, credits) VALUES
(101, 'Python', 3),
(102, 'Data Science', 4),
(103, 'SQL', 2),
(104, 'AI', 5);

-- ====================================
-- 3. Create Enrollments Table
-- ====================================
CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    marks INT,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

-- Insert sample data into Enrollments
INSERT INTO Enrollments (enrollment_id, student_id, course_id, marks) VALUES
(1, 1, 101, 85),
(2, 1, 102, 90),
(3, 2, 101, 78),
(4, 2, 103, 88),
(5, 3, 104, 92),
(6, 3, 102, 85),
(7, 4, 101, 80),
(8, 4, 104, 95);
