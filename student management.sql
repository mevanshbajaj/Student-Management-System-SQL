CREATE DATABASE IF NOT EXISTS student_management;
USE student_management;

CREATE TABLE students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    gender CHAR(1) NOT NULL,
    age INT NOT NULL,
    grade VARCHAR(2) NOT NULL,
    math_score INT NOT NULL,
    science_score INT NOT NULL,
    english_score INT NOT NULL
);

INSERT INTO students (name, gender, age, grade, math_score, science_score, english_score)
VALUES
    ('Aman Gupta', 'M', 15, '10', 85, 78, 74),
    ('Mehak Kaur', 'F', 14, '9', 76, 83, 91),
    ('Rohan Jain', 'M', 16, '11', 80, 88, 72),
    ('Isha Sharma', 'F', 16, '11', 96, 94, 92),
    ('Kabir Singh', 'M', 14, '9', 67, 71, 80),
    ('Neha Verma', 'F', 15, '10', 81, 76, 87),
    ('Yash Saini', 'M', 16, '11', 93, 89, 85),
    ('Simran Gill', 'F', 14, '9', 72, 69, 78),
    ('Dev Kumar', 'M', 15, '10', 59, 64, 73),
    ('Riya Bansal', 'F', 15, '10', 88, 90, 84);

SELECT * FROM students;

SELECT ROUND(AVG(math_score), 2) AS avg_math,
       ROUND(AVG(science_score), 2) AS avg_science,
       ROUND(AVG(english_score), 2) AS avg_english
FROM students;

SELECT name, math_score + science_score + english_score AS total
FROM students
WHERE math_score + science_score + english_score = (
    SELECT MAX(math_score + science_score + english_score)
    FROM students
);

SELECT grade, COUNT(*) AS student_count
FROM students
GROUP BY grade
ORDER BY CAST(grade AS UNSIGNED);

SELECT gender, ROUND(AVG(math_score + science_score + english_score) / 3.0, 2) AS avg_score
FROM students
GROUP BY gender;

SELECT name, math_score
FROM students
WHERE math_score > 80
ORDER BY math_score DESC;

UPDATE students
SET grade = '10'
WHERE student_id = 2;

SELECT student_id, name, grade FROM students WHERE student_id = 2;
