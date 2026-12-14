-- Sample schema for local Student Management System QA practice.
-- Use only in a disposable local MySQL instance, never a production database.

CREATE DATABASE IF NOT EXISTS student_management_test
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE student_management_test;

CREATE TABLE IF NOT EXISTS students (
  student_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  first_name VARCHAR(80) NOT NULL,
  last_name VARCHAR(80) NOT NULL,
  email VARCHAR(254) NOT NULL,
  phone VARCHAR(30) NULL,
  date_of_birth DATE NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (student_id),
  CONSTRAINT uq_students_email UNIQUE (email)
);

CREATE TABLE IF NOT EXISTS courses (
  course_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  course_code VARCHAR(20) NOT NULL,
  course_name VARCHAR(120) NOT NULL,
  PRIMARY KEY (course_id),
  CONSTRAINT uq_courses_code UNIQUE (course_code)
);

CREATE TABLE IF NOT EXISTS enrollments (
  enrollment_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  student_id INT UNSIGNED NOT NULL,
  course_id INT UNSIGNED NOT NULL,
  enrollment_date DATE NOT NULL,
  status ENUM('Active', 'Completed', 'Withdrawn') NOT NULL DEFAULT 'Active',
  PRIMARY KEY (enrollment_id),
  CONSTRAINT uq_enrollment_student_course UNIQUE (student_id, course_id),
  CONSTRAINT fk_enrollments_student FOREIGN KEY (student_id) REFERENCES students(student_id),
  CONSTRAINT fk_enrollments_course FOREIGN KEY (course_id) REFERENCES courses(course_id)
);
