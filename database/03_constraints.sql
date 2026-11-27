
-- 1. CLASSES CONSTRAINTS

ALTER TABLE classes
ADD CONSTRAINT chk_grade_level
CHECK (grade_level BETWEEN 1 AND 12);

ALTER TABLE classes
ADD CONSTRAINT uq_class_academic_year
UNIQUE (class_name, academic_year);


-- 2. STUDENTS CONSTRAINTS

ALTER TABLE students
ADD CONSTRAINT chk_student_gender
CHECK (gender IN ('Male', 'Female') OR gender IS NULL);

ALTER TABLE students
ADD CONSTRAINT uq_student_email
UNIQUE (email);


-- 3. PARENTS CONSTRAINTS

ALTER TABLE parents
ADD CONSTRAINT uq_parent_email
UNIQUE (email);


-- 4. SUBJECTS CONSTRAINTS

ALTER TABLE subjects
ADD CONSTRAINT uq_subject_name
UNIQUE (subject_name);


-- 5. SCHEDULES CONSTRAINTS

ALTER TABLE schedules
ADD CONSTRAINT chk_schedule_time
CHECK (end_time > start_time);

ALTER TABLE schedules
ADD CONSTRAINT uq_class_schedule
UNIQUE (class_id, day_of_week, start_time);


-- 6. GRADES CONSTRAINTS

ALTER TABLE grades
ADD CONSTRAINT chk_grade_value
CHECK (grade_value BETWEEN 1 AND 5);


-- 7. ATTENDANCE CONSTRAINTS

ALTER TABLE attendance
ADD CONSTRAINT chk_attendance_status
CHECK (attendance_status IN ('Present', 'Absent', 'Late'));

ALTER TABLE attendance
ADD CONSTRAINT uq_student_lesson_attendance
UNIQUE (student_id, lesson_id);


-- 8. HOMEWORK CONSTRAINTS

ALTER TABLE homework
ADD CONSTRAINT chk_homework_dates
CHECK (due_date IS NULL OR due_date >= assigned_date);


-- 9. HOMEWORK SUBMISSIONS CONSTRAINTS

ALTER TABLE homework_submissions
ADD CONSTRAINT chk_submission_status
CHECK (submission_status IN ('Pending', 'Submitted'));

ALTER TABLE homework_submissions
ADD CONSTRAINT chk_submission_grade
CHECK (grade IS NULL OR grade BETWEEN 1 AND 5);

ALTER TABLE homework_submissions
ADD CONSTRAINT uq_homework_student
UNIQUE (homework_id, student_id);


-- 10. ACTIVITY ENROLLMENTS CONSTRAINTS

ALTER TABLE activity_enrollments
ADD CONSTRAINT uq_activity_student
UNIQUE (activity_id, student_id);


-- 11. PAYMENTS CONSTRAINTS

ALTER TABLE payments
ADD CONSTRAINT chk_payment_amount
CHECK (amount > 0);

ALTER TABLE payments
ADD CONSTRAINT chk_payment_status
CHECK (payment_status IN ('Paid', 'Pending'));


-- ============================================
-- END OF CONSTRAINTS
-- ============================================
