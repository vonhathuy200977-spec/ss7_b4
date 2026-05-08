
CREATE DATABASE ss7_bt4;
USE ss7_bt4;

CREATE TABLE Courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) DEFAULT 0
);

CREATE TABLE Enrollments (
    enroll_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(100),
    course_id INT NULL
);

INSERT INTO courses (course_name, price)
VALUES
('Java Core', 2000000),
('Python Basic', 1500000),
('SQL Master', 1800000),
('ReactJS', 2500000),
('NodeJS', 2200000);

INSERT INTO enrollments (student_name, course_id)
VALUES
('Nguyen Van A', 1),
('Tran Thi B', 2),
('Le Van C', NULL);

SELECT * FROM courses;
SELECT * FROM enrollments;

SELECT *
FROM courses
WHERE id NOT IN (
    SELECT course_id
    FROM Enrollments
    WHERE course_id IS NOT NULL
);
