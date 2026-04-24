CREATE DATABASE dtb_SS04;
USE dtb_SS04;

CREATE TABLE Student (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    birth_date DATE,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Instructor (
    instructor_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Course (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    description TEXT,
    total_sessions INT CHECK (total_sessions > 0),
    instructor_id INT,
    FOREIGN KEY (instructor_id) REFERENCES Instructor(instructor_id)
);

CREATE TABLE Enrollment (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    UNIQUE (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES Course(course_id) ON DELETE CASCADE
);

CREATE TABLE Result (
    result_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    midterm_score FLOAT CHECK (midterm_score BETWEEN 0 AND 10),
    final_score FLOAT CHECK (final_score BETWEEN 0 AND 10),
    UNIQUE (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES Course(course_id) ON DELETE CASCADE
);

INSERT INTO Student (full_name, birth_date, email) VALUES
('Nguyen Van A', '2000-01-01', 'a@gmail.com'),
('Tran Thi B', '2001-02-02', 'b@gmail.com'),
('Le Van C', '2002-03-03', 'c@gmail.com'),
('Pham Thi D', '2000-04-04', 'd@gmail.com'),
('Hoang Van E', '2001-05-05', 'e@gmail.com');

INSERT INTO Instructor (full_name, email) VALUES
('Teacher 1', 't1@gmail.com'),
('Teacher 2', 't2@gmail.com'),
('Teacher 3', 't3@gmail.com'),
('Teacher 4', 't4@gmail.com'),
('Teacher 5', 't5@gmail.com');

INSERT INTO Course (course_name, description, total_sessions, instructor_id) VALUES
('Java', 'Java cơ bản', 20, 1),
('Python', 'Python từ A-Z', 25, 2),
('SQL', 'Database', 15, 3),
('Web', 'HTML CSS JS', 30, 4),
('AI', 'Machine Learning', 40, 5);

INSERT INTO Enrollment (student_id, course_id, enrollment_date) VALUES
(1,1,'2024-01-01'),
(1,2,'2024-01-02'),
(2,1,'2024-01-03'),
(3,3,'2024-01-04'),
(4,4,'2024-01-05');

INSERT INTO Result (student_id, course_id, midterm_score, final_score) VALUES
(1,1,7.5,8.0),
(1,2,6.0,7.0),
(2,1,8.5,9.0),
(3,3,5.5,6.5),
(4,4,9.0,9.5);

UPDATE Student
SET email = 'newemail@gmail.com'
WHERE student_id = 1;

UPDATE Course
SET description = 'Khóa học Java nâng cao'
WHERE course_id = 1;

UPDATE Result
SET final_score = 9.5
WHERE student_id = 1 AND course_id = 1;

DELETE FROM Enrollment
WHERE enrollment_id = 5;

DELETE FROM Result
WHERE student_id = 4 AND course_id = 4;

SELECT * FROM Student;
SELECT * FROM Instructor;
SELECT * FROM Course;
SELECT * FROM Enrollment;
SELECT * FROM Result;

SELECT 
    s.full_name,
    c.course_name,
    r.midterm_score,
    r.final_score,
    (r.midterm_score + r.final_score)/2 AS avg_score
FROM Result r
JOIN Student s ON r.student_id = s.student_id
JOIN Course c ON r.course_id = c.course_id;