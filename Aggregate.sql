CREATE DATABASE Studentdata;

USE Studentdata;

CREATE TABLE Student (
    id INT,
    dept VARCHAR(50),
    mark INT
);

INSERT INTO Student(id, dept, mark)
VALUES
(101, 'cse', 98),
(102, 'it', 96),
(103, 'ece', 97);


SELECT SUM(mark) FROM Student;


SELECT AVG(mark) FROM Student;


SELECT MAX(mark) FROM Student;


SELECT MIN(mark) FROM Student;


SELECT COUNT(*) FROM Student;

