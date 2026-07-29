-- =========================================================
-- Learning Management System (LMS) - PostgreSQL Schema & Seed
-- Database: lms_db
-- =========================================================

-- Drop tables if exists (Cascade)
DROP TABLE IF EXISTS attendance CASCADE;
DROP TABLE IF EXISTS assignments CASCADE;
DROP TABLE IF EXISTS enrollments CASCADE;
DROP TABLE IF EXISTS courses CASCADE;
DROP TABLE IF EXISTS trainers CASCADE;
DROP TABLE IF EXISTS students CASCADE;
DROP TABLE IF EXISTS users CASCADE;

-- 1. Users Table
CREATE TABLE users (
    id BIGSERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    role VARCHAR(20) NOT NULL CHECK (role IN ('ADMIN', 'TRAINER', 'STUDENT')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Students Table
CREATE TABLE students (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT UNIQUE REFERENCES users(id) ON DELETE CASCADE,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    enrollment_date DATE NOT NULL DEFAULT CURRENT_DATE
);

-- 3. Trainers Table
CREATE TABLE trainers (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT UNIQUE REFERENCES users(id) ON DELETE CASCADE,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    specialization VARCHAR(100)
);

-- 4. Courses Table
CREATE TABLE courses (
    id BIGSERIAL PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    description TEXT,
    duration_weeks INT NOT NULL DEFAULT 4,
    trainer_id BIGINT REFERENCES trainers(id) ON DELETE SET NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 5. Enrollments Table (Join table for Student & Course)
CREATE TABLE enrollments (
    id BIGSERIAL PRIMARY KEY,
    student_id BIGINT NOT NULL REFERENCES students(id) ON DELETE CASCADE,
    course_id BIGINT NOT NULL REFERENCES courses(id) ON DELETE CASCADE,
    enrollment_date DATE NOT NULL DEFAULT CURRENT_DATE,
    status VARCHAR(20) DEFAULT 'ACTIVE' CHECK (status IN ('ACTIVE', 'COMPLETED', 'DROPPED')),
    grade VARCHAR(5),
    CONSTRAINT uk_student_course UNIQUE (student_id, course_id)
);

-- 6. Assignments Table
CREATE TABLE assignments (
    id BIGSERIAL PRIMARY KEY,
    course_id BIGINT NOT NULL REFERENCES courses(id) ON DELETE CASCADE,
    title VARCHAR(150) NOT NULL,
    description TEXT,
    due_date DATE NOT NULL,
    max_score INT NOT NULL DEFAULT 100
);

-- 7. Attendance Table
CREATE TABLE attendance (
    id BIGSERIAL PRIMARY KEY,
    student_id BIGINT NOT NULL REFERENCES students(id) ON DELETE CASCADE,
    course_id BIGINT NOT NULL REFERENCES courses(id) ON DELETE CASCADE,
    attendance_date DATE NOT NULL DEFAULT CURRENT_DATE,
    status VARCHAR(20) NOT NULL CHECK (status IN ('PRESENT', 'ABSENT', 'LATE')),
    remarks VARCHAR(255),
    CONSTRAINT uk_attendance_student_course_date UNIQUE (student_id, course_id, attendance_date)
);

-- =========================================================
-- SEED DATA (Passwords hashed with BCrypt default 'admin123', 'password')
-- =========================================================

-- Sample Users
-- Passwords: admin -> $2a$10$wE6vN... (admin123), trainer1 -> (trainer123), student1 -> (student123)
INSERT INTO users (username, password, email, role) VALUES
('admin', '$2a$10$8.UnVuG9HHgffUDAlk8qfOUVGkqRzgVym507dGYpP7bK5gL21a7V2', 'admin@lms.com', 'ADMIN'),
('trainer_alex', '$2a$10$8.UnVuG9HHgffUDAlk8qfOUVGkqRzgVym507dGYpP7bK5gL21a7V2', 'alex.rivera@lms.com', 'TRAINER'),
('trainer_sarah', '$2a$10$8.UnVuG9HHgffUDAlk8qfOUVGkqRzgVym507dGYpP7bK5gL21a7V2', 'sarah.connor@lms.com', 'TRAINER'),
('student_john', '$2a$10$8.UnVuG9HHgffUDAlk8qfOUVGkqRzgVym507dGYpP7bK5gL21a7V2', 'john.doe@lms.com', 'STUDENT'),
('student_emma', '$2a$10$8.UnVuG9HHgffUDAlk8qfOUVGkqRzgVym507dGYpP7bK5gL21a7V2', 'emma.watson@lms.com', 'STUDENT');

-- Sample Trainers
INSERT INTO trainers (user_id, first_name, last_name, email, phone, specialization) VALUES
(2, 'Alex', 'Rivera', 'alex.rivera@lms.com', '+1-555-0192', 'Java Enterprise & Hibernate'),
(3, 'Sarah', 'Connor', 'sarah.connor@lms.com', '+1-555-0193', 'Database Architecture & PostgreSQL');

-- Sample Students
INSERT INTO students (user_id, first_name, last_name, email, phone, enrollment_date) VALUES
(4, 'John', 'Doe', 'john.doe@lms.com', '+1-555-0101', '2026-01-15'),
(5, 'Emma', 'Watson', 'emma.watson@lms.com', '+1-555-0102', '2026-02-01');

-- Sample Courses
INSERT INTO courses (title, description, duration_weeks, trainer_id) VALUES
('Java 17 & Hibernate ORM Masterclass', 'Comprehensive guide to building enterprise Java applications using modern JPA, Hibernate, and Servlets.', 8, 1),
('PostgreSQL Relational DB Design', 'Master indexing, query optimization, JPQL, and database normalisation.', 6, 2),
('Full Stack Web Architecture with JSP & Bootstrap 5', 'Build dynamic enterprise portals with server-side rendering and responsive Bootstrap components.', 4, 1);

-- Sample Enrollments
INSERT INTO enrollments (student_id, course_id, enrollment_date, status, grade) VALUES
(1, 1, '2026-01-20', 'ACTIVE', 'A'),
(1, 2, '2026-02-05', 'ACTIVE', 'B+'),
(2, 1, '2026-02-10', 'ACTIVE', 'A+');

-- Sample Assignments
INSERT INTO assignments (course_id, title, description, due_date, max_score) VALUES
(1, 'Hibernate Entity Mapping Project', 'Design @OneToMany and @ManyToMany relationships for an E-commerce system.', '2026-08-15', 100),
(1, 'JPA Criteria Query Challenge', 'Implement dynamic filtering using CriteriaBuilder and HQL.', '2026-08-30', 100),
(2, 'Database Indexing & Query Tuning', 'Analyze EXPLAIN ANALYZE execution plans for PostgreSQL.', '2026-08-20', 50);

-- Sample Attendance
INSERT INTO attendance (student_id, course_id, attendance_date, status, remarks) VALUES
(1, 1, '2026-07-25', 'PRESENT', 'On time'),
(1, 1, '2026-07-26', 'PRESENT', 'Active participation'),
(2, 1, '2026-07-25', 'PRESENT', 'On time'),
(2, 1, '2026-07-26', 'LATE', 'Traffic delay');
