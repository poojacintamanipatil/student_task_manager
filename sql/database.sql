CREATE DATABASE student_task_manager;

USE student_task_manager;

CREATE TABLE students
(
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    gender VARCHAR(20),
    mobile_number VARCHAR(20),
    email VARCHAR(100),
    course_name VARCHAR(100),
    admission_date DATE
);

INSERT INTO students
(
    first_name,
    last_name,
    gender,
    mobile_number,
    email,
    course_name,
    admission_date
)
VALUES
(
    'pooja',
    'patil',
    'female',
    '7875414255',
    'poojacintamanipatil2006@gmail.com',
    'python',
    CURDATE()
);

SELECT * FROM students;

CREATE TABLE attendance
(
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    attendance_date DATE,
    attendance_status VARCHAR(20),
    remarks TEXT,
    FOREIGN KEY (student_id)
    REFERENCES students(student_id)
);

SHOW DATABASES;

CREATE TABLE tasks
(
    task_id INT AUTO_INCREMENT PRIMARY KEY,
    task_name VARCHAR(100) NOT NULL,
    due_date DATE,
    maximum_marks INT NOT NULL DEFAULT 100,
    task_description TEXT
);

SHOW TABLES;

DESCRIBE attendance;

SELECT
    students.first_name,
    students.last_name,
    attendance.attendance_date,
    attendance.attendance_status
FROM attendance
INNER JOIN students
ON attendance.student_id = students.student_id;

CREATE TABLE student_tasks
(
    student_task_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    task_id INT,
    assigned_date DATE,
    submission_status VARCHAR(20) DEFAULT 'Pending',
    marks_obtained INT DEFAULT 0,
    submission_date DATE,
    remarks TEXT,
    FOREIGN KEY (student_id)
    REFERENCES students(student_id),
    FOREIGN KEY (task_id)
    REFERENCES tasks(task_id)
);

CREATE TABLE users
(
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(100),
    password VARCHAR(100),
    full_name VARCHAR(200)
);

INSERT INTO users
(
    username,
    password,
    full_name
)
VALUES
(
    'Pooja',
    'pooja06',
    'Pooja Patil'
);

SHOW TABLES;