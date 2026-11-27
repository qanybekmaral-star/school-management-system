
-- 1. CLASSES
CREATE TABLE classes (
    class_id SERIAL PRIMARY KEY,
    class_name VARCHAR(20) NOT NULL,
    grade_level INT NOT NULL,
    academic_year VARCHAR(20) NOT NULL,
    room_number VARCHAR(20)
);

-- 2. STUDENTS
CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    date_of_birth DATE NOT NULL,
    gender VARCHAR(10),
    email VARCHAR(100),
    phone VARCHAR(20),
    enrollment_date DATE DEFAULT CURRENT_DATE,
    class_id INT REFERENCES classes(class_id)
);

-- 3. PARENTS
CREATE TABLE parents (
    parent_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    email VARCHAR(100),
    address VARCHAR(200)
);

-- 4. STUDENT_PARENTS
CREATE TABLE student_parents (
    student_id INT REFERENCES students(student_id),
    parent_id INT REFERENCES parents(parent_id),
    relationship VARCHAR(30),
    PRIMARY KEY (student_id, parent_id)
);

-- 5. TEACHERS
CREATE TABLE teachers (
    teacher_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20),
    hire_date DATE,
    specialization VARCHAR(100)
);

-- 6. SUBJECTS
CREATE TABLE subjects (
    subject_id SERIAL PRIMARY KEY,
    subject_name VARCHAR(100) NOT NULL,
    description TEXT
);

-- 7. TEACHER_SUBJECTS
CREATE TABLE teacher_subjects (
    teacher_id INT REFERENCES teachers(teacher_id),
    subject_id INT REFERENCES subjects(subject_id),
    PRIMARY KEY (teacher_id, subject_id)
);

-- 8. SCHEDULES
CREATE TABLE schedules (
    schedule_id SERIAL PRIMARY KEY,
    class_id INT NOT NULL REFERENCES classes(class_id),
    teacher_id INT NOT NULL REFERENCES teachers(teacher_id),
    subject_id INT NOT NULL REFERENCES subjects(subject_id),
    day_of_week VARCHAR(15) NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    room_number VARCHAR(20)
);

-- 9. LESSONS
CREATE TABLE lessons (
    lesson_id SERIAL PRIMARY KEY,
    schedule_id INT NOT NULL REFERENCES schedules(schedule_id),
    lesson_date DATE NOT NULL,
    topic VARCHAR(200),
    description TEXT
);

-- 10. GRADES
CREATE TABLE grades (
    grade_id SERIAL PRIMARY KEY,
    student_id INT NOT NULL REFERENCES students(student_id),
    lesson_id INT NOT NULL REFERENCES lessons(lesson_id),
    grade_value NUMERIC(4,2) NOT NULL,
    grade_date DATE DEFAULT CURRENT_DATE,
    comments TEXT
);

-- 11. ATTENDANCE
CREATE TABLE attendance (
    attendance_id SERIAL PRIMARY KEY,
    student_id INT NOT NULL REFERENCES students(student_id),
    lesson_id INT NOT NULL REFERENCES lessons(lesson_id),
    attendance_status VARCHAR(20) NOT NULL,
    notes TEXT
);

-- 12. HOMEWORK
CREATE TABLE homework (
    homework_id SERIAL PRIMARY KEY,
    lesson_id INT NOT NULL REFERENCES lessons(lesson_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    assigned_date DATE DEFAULT CURRENT_DATE,
    due_date DATE
);

-- 13. HOMEWORK_SUBMISSIONS
CREATE TABLE homework_submissions (
    submission_id SERIAL PRIMARY KEY,
    homework_id INT NOT NULL REFERENCES homework(homework_id),
    student_id INT NOT NULL REFERENCES students(student_id),
    submission_date TIMESTAMP,
    submission_text TEXT,
    submission_status VARCHAR(30) DEFAULT 'Pending',
    grade NUMERIC(4,2)
);

-- 14. EXTRACURRICULAR_ACTIVITIES
CREATE TABLE extracurricular_activities (
    activity_id SERIAL PRIMARY KEY,
    activity_name VARCHAR(100) NOT NULL,
    description TEXT,
    activity_date DATE,
    location VARCHAR(100),
    teacher_id INT REFERENCES teachers(teacher_id)
);

-- 15. ACTIVITY_ENROLLMENTS
CREATE TABLE activity_enrollments (
    enrollment_id SERIAL PRIMARY KEY,
    activity_id INT NOT NULL REFERENCES extracurricular_activities(activity_id),
    student_id INT NOT NULL REFERENCES students(student_id),
    enrollment_date DATE DEFAULT CURRENT_DATE
);

-- 16. PAYMENTS
CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    student_id INT NOT NULL REFERENCES students(student_id),
    amount NUMERIC(10,2) NOT NULL,
    payment_date DATE DEFAULT CURRENT_DATE,
    payment_type VARCHAR(50),
    payment_status VARCHAR(30) DEFAULT 'Pending'
);

-- ============================================
-- END OF TABLE CREATION
-- ============================================
