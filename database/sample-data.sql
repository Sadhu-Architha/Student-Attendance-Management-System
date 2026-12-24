
USE student_attendance;

INSERT INTO students
(name, roll_number, department, email)
VALUES
('Rahul', '101', 'IT', 'rahul@gmail.com'),
('Priya', '102', 'CSE', 'priya@gmail.com'),
('Anil', '103', 'ECE', 'anil@gmail.com');

INSERT INTO attendance
(student_id, attendance_date, status)
VALUES
(1, '2026-12-24', 'Present'),
(2, '2026-12-24', 'Absent'),
(3, '2026-12-24', 'Present');
