CREATE DATABASE StudenDB;
CREATE SCHEMA IF NOT EXISTS student_management;

SET search_path TO student_management;

DROP TABLE IF EXISTS students;

CREATE TABLE students (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    age INT NOT NULL,
    major VARCHAR(50) NOT NULL,
    gpa DECIMAL(3,2) NOT NULL,
    CONSTRAINT chk_students_age CHECK (age > 0),
    CONSTRAINT chk_students_gpa CHECK (gpa >= 0 AND gpa <= 4.00)
);

-- Thêm dữ liệu mẫu
INSERT INTO students (name, age, major, gpa)
VALUES
    ('An', 20, 'CNTT', 3.50),
    ('Bình', 21, 'Toán', 3.20),
    ('Cường', 22, 'CNTT', 3.80),
    ('Dương', 20, 'Vật lý', 3.00),
    ('Em', 21, 'CNTT', 2.90);

INSERT INTO students (name, age, major, gpa)
VALUES ('Hùng', 23, 'Hóa học', 3.40);

UPDATE students
SET gpa = 3.60
WHERE name = 'Bình';

DELETE FROM students
WHERE gpa < 3.00;

SELECT name, major
FROM students
ORDER BY gpa DESC;

SELECT name
FROM students
WHERE major = 'CNTT'
    LIMIT 1;

SELECT *
FROM students
WHERE gpa BETWEEN 3.00 AND 3.60;

SELECT *
FROM students
WHERE name ILIKE 'C%';

SELECT *
FROM students
ORDER BY name ASC
    LIMIT 3;

SELECT *
FROM students
ORDER BY name ASC
    LIMIT 3 OFFSET 1;