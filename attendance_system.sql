-- attendance_system.sql
-- Creates the `attendance_system` database and required tables for the project.
-- Run this from phpMyAdmin or the MySQL client (see DATABASE_SETUP.md).

CREATE DATABASE IF NOT EXISTS `attendance_system` CHARACTER SET = 'utf8mb4' COLLATE = 'utf8mb4_unicode_ci';
USE `attendance_system`;

-- Admin users (for admin_login.php / admin_profile.php)
CREATE TABLE IF NOT EXISTS `admin_users` (
  `id` INT PRIMARY KEY AUTO_INCREMENT,
  `username` VARCHAR(100) NOT NULL,
  `email` VARCHAR(255) NOT NULL,
  `password` VARCHAR(255) NOT NULL,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY `uq_admin_email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Generic users table used by forget_password.php (optional/general)
CREATE TABLE IF NOT EXISTS `users` (
  `id` INT PRIMARY KEY AUTO_INCREMENT,
  `name` VARCHAR(255),
  `email` VARCHAR(255) NOT NULL,
  `password` VARCHAR(255) NOT NULL,
  `role` VARCHAR(50) DEFAULT 'user',
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY `uq_users_email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Courses table (as used by manage_courses.php)
CREATE TABLE IF NOT EXISTS `courses` (
  `id` INT PRIMARY KEY AUTO_INCREMENT,
  `code` VARCHAR(20) UNIQUE NOT NULL,
  `title` VARCHAR(255) NOT NULL,
  `credit` INT NOT NULL DEFAULT 3,
  `department` VARCHAR(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Students table (as used by manage_students.php and attendance_reports)
CREATE TABLE IF NOT EXISTS `students` (
  `id` INT PRIMARY KEY AUTO_INCREMENT,
  `name` VARCHAR(255) NOT NULL,
  `email` VARCHAR(255) NOT NULL,
  `username` VARCHAR(100) NOT NULL,
  `department` VARCHAR(50) DEFAULT NULL,
  `course` TEXT DEFAULT NULL, -- stores comma-separated course IDs
  `password` VARCHAR(255) NOT NULL,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY `uq_students_email` (`email`),
  UNIQUE KEY `uq_students_username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Teachers table (as used by manage_teachers.php)
CREATE TABLE IF NOT EXISTS `teachers` (
  `id` INT PRIMARY KEY AUTO_INCREMENT,
  `name` VARCHAR(255) NOT NULL,
  `email` VARCHAR(255) NOT NULL,
  `username` VARCHAR(100) NOT NULL,
  `password` VARCHAR(255) NOT NULL,
  `department` VARCHAR(50) DEFAULT 'CSE',
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY `uq_teachers_email` (`email`),
  UNIQUE KEY `uq_teachers_username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Pivot table between teachers and courses
CREATE TABLE IF NOT EXISTS `teacher_courses` (
  `id` INT PRIMARY KEY AUTO_INCREMENT,
  `teacher_id` INT NOT NULL,
  `course_id` INT NOT NULL,
  FOREIGN KEY (`teacher_id`) REFERENCES `teachers`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`course_id`) REFERENCES `courses`(`id`) ON DELETE CASCADE,
  UNIQUE KEY `unique_teacher_course` (`teacher_id`,`course_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Class schedules (used when teachers are added)
CREATE TABLE IF NOT EXISTS `class_schedules` (
  `id` INT PRIMARY KEY AUTO_INCREMENT,
  `teacher_id` INT NOT NULL,
  `course_id` INT NOT NULL,
  `class_date` DATE NOT NULL,
  `start_time` TIME NOT NULL,
  `end_time` TIME NOT NULL,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`teacher_id`) REFERENCES `teachers`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`course_id`) REFERENCES `courses`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Attendance records (as in attendance_records.php)
CREATE TABLE IF NOT EXISTS `attendance_records` (
    `id` INT PRIMARY KEY AUTO_INCREMENT,
    `student_id` INT NOT NULL,
    `course_id` INT NOT NULL,
    `date` DATE NOT NULL,
    `status` ENUM('present','absent','late') NOT NULL,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (`student_id`) REFERENCES `students`(`id`) ON DELETE CASCADE,
    FOREIGN KEY (`course_id`) REFERENCES `courses`(`id`) ON DELETE CASCADE,
    UNIQUE KEY `unique_attendance` (`student_id`, `course_id`, `date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Optional: seed a default admin user if none exists (commented out)
-- INSERT INTO admin_users (username, email, password) VALUES ('admin', 'admin@example.com', '<hashed_password>');

-- Default admin seed (recommended: generate hashed password locally)
-- To append a secure bcrypt-hashed INSERT for the default admin run:
--   php generate_admin_seed.php --append
-- Example template (DO NOT use plain-text passwords):
-- INSERT INTO `admin_users` (`username`,`email`,`password`,`created_at`) 
-- VALUES ('Nabila', 'nabila@gmail.com', '<bcrypt_hash_here>', NOW());

-- End of file
