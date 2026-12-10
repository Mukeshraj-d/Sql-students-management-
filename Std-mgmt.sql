
CREATE DATABASE StudentDB;
USE StudentDB;

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    department VARCHAR(50),
    age INT,
    email VARCHAR(100)
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    credits INT
);

CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    marks INT,
    FOREIGN KEY (student_id)
        REFERENCES Students(student_id),
    FOREIGN KEY (course_id)
        REFERENCES Courses(course_id)
);

INSERT INTO Students VALUES
(1, 'Mukeshraj', 'IT', 21, 'mukeshraj@gmail.com'),
(2, 'Arun', 'CSE', 22, 'arun@gmail.com'),
(3, 'Kumar', 'IT', 21, 'kumar@gmail.com');

INSERT INTO Courses VALUES
(101, 'Java Programming', 4),
(102, 'Database Management', 3);

INSERT INTO Enrollments VALUES
(1, 1, 101, 90),
(2, 1, 102, 85),
(3, 2, 101, 80);

-- View all students
SELECT * FROM Students;

-- Find IT students
SELECT * FROM Students
WHERE department = 'IT';

-- Join student and course details
SELECT s.student_name,
       c.course_name,
       e.marks
FROM Enrollments e
JOIN Students s
ON e.student_id = s.student_id
JOIN Courses c
ON e.course_id = c.course_id;

-- Calculate average marks
SELECT AVG(marks) AS average_marks
FROM Enrollments;
