
# Student Attendance Management System

## Project Overview

The Student Attendance Management System is a Java-based
web application used to manage student information and
daily attendance records.

The application allows administrators to add, view, update
and delete student records. It also provides attendance
management and a dashboard to view attendance statistics.

## Technologies Used

- Java
- JSP
- Jakarta Servlets
- JDBC
- MySQL
- Apache Tomcat
- HTML
- CSS
- Git
- GitHub
- Docker (planned deployment phase)
- GitHub Actions (planned CI/CD phase)
- AWS EC2 (planned deployment phase)

## Features

- Add student records
- View all students
- Search students
- Update student information
- Delete student records
- Mark daily attendance
- Prevent duplicate attendance for a student on the same date
- View attendance records
- Dashboard with attendance statistics

## Database

Database name: student_attendance

Tables:

1. students
2. attendance

Database schema is available in:

database/schema.sql

Sample records are available in:

database/sample-data.sql

## Project Structure

StudentAttendanceSystem/
|
|-- src/
|   |-- com/attendance/controller/
|   |-- com/attendance/dao/
|   |-- com/attendance/database/
|   |-- com/attendance/model/
|
|-- web/
|   |-- WEB-INF/
|   |-- assets/
|   |-- index.jsp
|   |-- students.jsp
|   |-- attendance.jsp
|   |-- dashboard.jsp
|
|-- database/
|   |-- schema.sql
|   |-- sample-data.sql
|
|-- lib/
|-- build/
|-- build.ps1
|-- .gitignore
|-- README.md

## Database Configuration

Configure the following environment variables before
starting Tomcat:

DB_URL
DB_USERNAME
DB_PASSWORD

Example local database URL:

jdbc:mysql://localhost:3307/student_attendance

Do not commit database passwords or other secrets.

## Build Instructions

Run the following command from the project root:

.\build.ps1

The generated WAR file will be available at:

build/StudentAttendanceSystem.war

## Application URL

http://localhost:8080/StudentAttendanceSystem/

## Author

Sadhu Architha
