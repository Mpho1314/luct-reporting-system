-- backend/database/schema.sql
-- Create Database
CREATE DATABASE IF NOT EXISTS reporting_system;
USE reporting_system;

-- Users Table
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role ENUM('student', 'lecturer', 'PRL', 'PL') NOT NULL
);

-- Courses Table
CREATE TABLE courses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    code VARCHAR(20) NOT NULL,
    faculty VARCHAR(50) NOT NULL,
    lecturer_id INT,
    FOREIGN KEY (lecturer_id) REFERENCES users(id)
);

-- Lectures Table
CREATE TABLE lectures (
    id INT AUTO_INCREMENT PRIMARY KEY,
    faculty_name VARCHAR(100) NOT NULL,
    class_name VARCHAR(100) NOT NULL,
    course_id INT NOT NULL,
    lecturer_id INT NOT NULL,
    date DATE NOT NULL,
    scheduled_time TIME NOT NULL,
    course_code VARCHAR(50),
    week INT NOT NULL,
    topic VARCHAR(255),
    outcomes TEXT,
    students_present INT,
    students_registered INT,
    attendance VARCHAR(50),
    venue VARCHAR(100),
    recommendations TEXT,
    FOREIGN KEY (course_id) REFERENCES courses(id),
    FOREIGN KEY (lecturer_id) REFERENCES users(id)
);

-- Ratings Table
CREATE TABLE ratings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    lecture_id INT NOT NULL,
    student_id INT NOT NULL,
    rating TINYINT NOT NULL,
    comment TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (lecture_id) REFERENCES lectures(id),
    FOREIGN KEY (student_id) REFERENCES users(id)
);

-- Reports Table
CREATE TABLE reports (
    id INT AUTO_INCREMENT PRIMARY KEY,
    lecture_id INT NOT NULL,
    prl_feedback TEXT,
    FOREIGN KEY (lecture_id) REFERENCES lectures(id)
);