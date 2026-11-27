
-- 1. CLASSES
INSERT INTO classes (class_name, grade_level, academic_year, room_number)
VALUES
('10A', 10, '2026-2027', '101'),
('10B', 10, '2026-2027', '102'),
('11A', 11, '2026-2027', '201');

-- 2. STUDENTS
INSERT INTO students
(first_name, last_name, date_of_birth, gender, email, phone, class_id)
VALUES
('Ali', 'Nurgaliyev', '2010-03-15', 'Male', 'ali@gmail.com', '87010000001', 1),
('Aruzhan', 'Sadykova', '2010-06-20', 'Female', 'aruzhan@gmail.com', '87010000002', 1),
('Dias', 'Bekov', '2010-09-10', 'Male', 'dias@gmail.com', '87010000003', 1),
('Madina', 'Kassenova', '2010-01-25', 'Female', 'madina@gmail.com', '87010000004', 2),
('Alikhan', 'Omarov', '2010-11-05', 'Male', 'alikhan@gmail.com', '87010000005', 2),
('Aigerim', 'Tulegenova', '2010-04-12', 'Female', 'aigerim@gmail.com', '87010000006', 2),
('Nursultan', 'Abayev', '2009-07-18', 'Male', 'nursultan@gmail.com', '87010000007', 3),
('Dana', 'Serikova', '2009-02-28', 'Female', 'dana@gmail.com', '87010000008', 3),
('Arman', 'Zhaksylykov', '2009-12-08', 'Male', 'arman@gmail.com', '87010000009', 3),
('Kamila', 'Muratova', '2009-05-22', 'Female', 'kamila@gmail.com', '87010000010', 3);

-- 3. PARENTS
INSERT INTO parents
(first_name, last_name, phone, email, address)
VALUES
('Nurlan', 'Nurgaliyev', '87020000001', 'nurlan@gmail.com', 'Almaty'),
('Gulnar', 'Sadykova', '87020000002', 'gulnar@gmail.com', 'Almaty'),
('Marat', 'Bekov', '87020000003', 'marat@gmail.com', 'Almaty'),
('Aigul', 'Kassenova', '87020000004', 'aigul@gmail.com', 'Astana'),
('Bolat', 'Omarov', '87020000005', 'bolat@gmail.com', 'Astana'),
('Saule', 'Tulegenova', '87020000006', 'saule@gmail.com', 'Astana'),
('Kanat', 'Abayev', '87020000007', 'kanat@gmail.com', 'Shymkent'),
('Zhanar', 'Serikova', '87020000008', 'zhanar@gmail.com', 'Shymkent');

-- 4. STUDENT_PARENTS
INSERT INTO student_parents (student_id, parent_id, relationship)
VALUES
(1, 1, 'Father'),
(2, 2, 'Mother'),
(3, 3, 'Father'),
(4, 4, 'Mother'),
(5, 5, 'Father'),
(6, 6, 'Mother'),
(7, 7, 'Father'),
(8, 8, 'Mother'),
(9, 1, 'Father'),
(10, 2, 'Mother');

-- 5. TEACHERS
INSERT INTO teachers
(first_name, last_name, email, phone, hire_date, specialization)
VALUES
('Ainur', 'Iskakova', 'ainur@school.kz', '87030000001', '2018-08-20', 'Mathematics'),
('Serik', 'Akhmetov', 'serik@school.kz', '87030000002', '2019-09-01', 'Physics'),
('Dana', 'Kairatova', 'dana.teacher@school.kz', '87030000003', '2020-01-15', 'English'),
('Murat', 'Bekenov', 'murat@school.kz', '87030000004', '2017-08-25', 'Informatics'),
('Gulzira', 'Nazarova', 'gulzira@school.kz', '87030000005', '2021-09-01', 'History');

-- 6. SUBJECTS
INSERT INTO subjects (subject_name, description)
VALUES
('Mathematics', 'Algebra and Geometry'),
('Physics', 'Fundamental Physics'),
('English', 'English Language'),
('Informatics', 'Computer Science and Programming'),
('History', 'World and Kazakhstan History'),
('Biology', 'General Biology');

-- 7. TEACHER_SUBJECTS
INSERT INTO teacher_subjects (teacher_id, subject_id)
VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(1, 6);

-- 8. SCHEDULES
INSERT INTO schedules
(class_id, teacher_id, subject_id, day_of_week, start_time, end_time, room_number)
VALUES
(1, 1, 1, 'Monday', '08:30', '09:15', '101'),
(1, 2, 2, 'Monday', '09:25', '10:10', '102'),
(1, 3, 3, 'Tuesday', '08:30', '09:15', '103'),
(2, 4, 4, 'Monday', '10:20', '11:05', '104'),
(2, 5, 5, 'Tuesday', '09:25', '10:10', '105'),
(3, 1, 1, 'Wednesday', '08:30', '09:15', '201'),
(3, 2, 2, 'Thursday', '09:25', '10:10', '202'),
(3, 3, 3, 'Friday', '08:30', '09:15', '203');

-- 9. LESSONS
INSERT INTO lessons (schedule_id, lesson_date, topic, description)
VALUES
(1, '2026-09-07', 'Linear Equations', 'Solving linear equations'),
(2, '2026-09-07', 'Motion and Speed', 'Introduction to motion'),
(3, '2026-09-08', 'English Grammar', 'Present Simple Tense'),
(4, '2026-09-07', 'Introduction to SQL', 'Database fundamentals'),
(5, '2026-09-08', 'Ancient History', 'Ancient civilizations'),
(6, '2026-09-09', 'Quadratic Equations', 'Solving quadratic equations'),
(7, '2026-09-10', 'Electricity', 'Basic electrical circuits'),
(8, '2026-09-11', 'Vocabulary', 'English vocabulary practice');

-- 10. GRADES
INSERT INTO grades
(student_id, lesson_id, grade_value, grade_date, comments)
VALUES
(1, 1, 5, '2026-09-07', 'Excellent'),
(2, 1, 4, '2026-09-07', 'Good'),
(3, 1, 3, '2026-09-07', 'Satisfactory'),
(4, 4, 5, '2026-09-07', 'Excellent'),
(5, 4, 4, '2026-09-07', 'Good'),
(6, 5, 5, '2026-09-08', 'Excellent'),
(7, 6, 5, '2026-09-09', 'Excellent'),
(8, 6, 4, '2026-09-09', 'Good'),
(9, 7, 3, '2026-09-10', 'Satisfactory'),
(10, 8, 5, '2026-09-11', 'Excellent'),
(1, 2, 4, '2026-09-07', 'Good'),
(2, 3, 5, '2026-09-08', 'Excellent');

-- 11. ATTENDANCE
INSERT INTO attendance
(student_id, lesson_id, attendance_status, notes)
VALUES
(1, 1, 'Present', 'On time'),
(2, 1, 'Present', 'On time'),
(3, 1, 'Absent', 'No explanation'),
(4, 4, 'Present', 'On time'),
(5, 4, 'Late', 'Arrived late'),
(6, 5, 'Present', 'On time'),
(7, 6, 'Present', 'On time'),
(8, 6, 'Absent', 'Medical reason'),
(9, 7, 'Present', 'On time'),
(10, 8, 'Present', 'On time');

-- 12. HOMEWORK
INSERT INTO homework
(lesson_id, title, description, assigned_date, due_date)
VALUES
(1, 'Algebra Exercises', 'Complete exercises 1-10', '2026-09-07', '2026-09-10'),
(2, 'Physics Problems', 'Solve motion problems', '2026-09-07', '2026-09-11'),
(3, 'Grammar Practice', 'Complete grammar exercises', '2026-09-08', '2026-09-12'),
(4, 'SQL Practice', 'Write five SQL queries', '2026-09-07', '2026-09-14'),
(5, 'History Essay', 'Write an essay about ancient civilizations', '2026-09-08', '2026-09-15');

-- 13. HOMEWORK_SUBMISSIONS
INSERT INTO homework_submissions
(homework_id, student_id, submission_date, submission_text, submission_status, grade)
VALUES
(1, 1, '2026-09-09 15:30:00', 'Completed all exercises', 'Submitted', 5),
(1, 2, '2026-09-10 12:00:00', 'Completed exercises', 'Submitted', 4),
(1, 3, NULL, NULL, 'Pending', NULL),
(2, 1, '2026-09-10 14:00:00', 'Physics solutions', 'Submitted', 5),
(3, 4, '2026-09-11 16:00:00', 'Grammar tasks completed', 'Submitted', 5),
(4, 5, NULL, NULL, 'Pending', NULL),
(4, 6, '2026-09-12 10:00:00', 'SQL queries completed', 'Submitted', 4),
(5, 7, '2026-09-13 11:00:00', 'History essay', 'Submitted', 5);

-- 14. EXTRACURRICULAR_ACTIVITIES
INSERT INTO extracurricular_activities
(activity_name, description, activity_date, location, teacher_id)
VALUES
('Programming Club', 'Basic programming lessons', '2026-10-01', 'Computer Lab', 4),
('Mathematics Olympiad', 'School mathematics competition', '2026-10-05', 'Room 101', 1),
('English Speaking Club', 'English speaking practice', '2026-10-10', 'Room 103', 3);

-- 15. ACTIVITY_ENROLLMENTS
INSERT INTO activity_enrollments
(activity_id, student_id)
VALUES
(1, 1),
(1, 5),
(1, 7),
(2, 2),
(2, 3),
(2, 8),
(3, 4),
(3, 6),
(3, 10);

-- 16. PAYMENTS
INSERT INTO payments
(student_id, amount, payment_date, payment_type, payment_status)
VALUES
(1, 25000, '2026-09-01', 'Tuition', 'Paid'),
(2, 25000, '2026-09-02', 'Tuition', 'Paid'),
(3, 25000, '2026-09-03', 'Tuition', 'Pending'),
(4, 25000, '2026-09-01', 'Tuition', 'Paid'),
(5, 25000, '2026-09-04', 'Tuition', 'Pending'),
(6, 25000, '2026-09-05', 'Tuition', 'Paid'),
(7, 30000, '2026-09-01', 'Tuition', 'Paid'),
(8, 30000, '2026-09-02', 'Tuition', 'Paid'),
(9, 30000, '2026-09-03', 'Tuition', 'Pending'),
(10, 30000, '2026-09-04', 'Tuition', 'Paid');

-- ============================================
-- END OF DATA INSERTION
-- ============================================
