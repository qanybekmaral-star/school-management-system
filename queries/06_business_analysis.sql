
-- 1. Total number of students
SELECT COUNT(*) AS total_students
FROM students;


-- 2. Number of students in each class
SELECT
    c.class_name,
    COUNT(s.student_id) AS student_count
FROM classes c
LEFT JOIN students s
ON c.class_id = s.class_id
GROUP BY c.class_id, c.class_name
ORDER BY student_count DESC;


-- 3. Average grade of each student
SELECT
    s.student_id,
    s.first_name,
    s.last_name,
    ROUND(AVG(g.grade_value), 2) AS average_grade
FROM students s
JOIN grades g
ON s.student_id = g.student_id
GROUP BY s.student_id, s.first_name, s.last_name
ORDER BY average_grade DESC;


-- 4. Top performing students
SELECT
    s.first_name,
    s.last_name,
    ROUND(AVG(g.grade_value), 2) AS average_grade
FROM students s
JOIN grades g
ON s.student_id = g.student_id
GROUP BY s.student_id, s.first_name, s.last_name
HAVING AVG(g.grade_value) >= 4.5
ORDER BY average_grade DESC;


-- 5. Total payment revenue
SELECT
    SUM(amount) AS total_revenue
FROM payments
WHERE payment_status = 'Paid';


-- 6. Pending payments
SELECT
    s.first_name,
    s.last_name,
    p.amount,
    p.payment_status
FROM students s
JOIN payments p
ON s.student_id = p.student_id
WHERE p.payment_status = 'Pending';


-- 7. Payment statistics by status
SELECT
    payment_status,
    COUNT(*) AS payment_count,
    SUM(amount) AS total_amount
FROM payments
GROUP BY payment_status;


-- 8. Attendance statistics
SELECT
    attendance_status,
    COUNT(*) AS total_records
FROM attendance
GROUP BY attendance_status;


-- 9. Student attendance percentage
SELECT
    s.student_id,
    s.first_name,
    s.last_name,
    COUNT(a.attendance_id) AS total_lessons,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE a.attendance_status = 'Present'
        ) / NULLIF(COUNT(a.attendance_id), 0),
        2
    ) AS attendance_percentage
FROM students s
JOIN attendance a
ON s.student_id = a.student_id
GROUP BY s.student_id, s.first_name, s.last_name
ORDER BY attendance_percentage DESC;


-- 10. Teacher workload
SELECT
    t.teacher_id,
    t.first_name,
    t.last_name,
    COUNT(sch.schedule_id) AS total_lessons
FROM teachers t
LEFT JOIN schedules sch
ON t.teacher_id = sch.teacher_id
GROUP BY t.teacher_id, t.first_name, t.last_name
ORDER BY total_lessons DESC;


-- 11. Number of subjects taught by each teacher
SELECT
    t.first_name,
    t.last_name,
    COUNT(ts.subject_id) AS total_subjects
FROM teachers t
LEFT JOIN teacher_subjects ts
ON t.teacher_id = ts.teacher_id
GROUP BY t.teacher_id, t.first_name, t.last_name
ORDER BY total_subjects DESC;


-- 12. Homework submission statistics
SELECT
    submission_status,
    COUNT(*) AS total_submissions
FROM homework_submissions
GROUP BY submission_status;


-- 13. Students who have not submitted homework
SELECT
    s.first_name,
    s.last_name,
    h.title
FROM homework_submissions hs
JOIN students s
ON hs.student_id = s.student_id
JOIN homework h
ON hs.homework_id = h.homework_id
WHERE hs.submission_status = 'Pending';


-- 14. Most popular extracurricular activities
SELECT
    ea.activity_name,
    COUNT(ae.student_id) AS participants
FROM extracurricular_activities ea
LEFT JOIN activity_enrollments ae
ON ea.activity_id = ae.activity_id
GROUP BY ea.activity_id, ea.activity_name
ORDER BY participants DESC;


-- 15. Average grade by class
SELECT
    c.class_name,
    ROUND(AVG(g.grade_value), 2) AS average_grade
FROM classes c
JOIN students s
ON c.class_id = s.class_id
JOIN grades g
ON s.student_id = g.student_id
GROUP BY c.class_id, c.class_name
ORDER BY average_grade DESC;


-- 16. Overall school statistics
SELECT
    (SELECT COUNT(*) FROM students) AS total_students,
    (SELECT COUNT(*) FROM teachers) AS total_teachers,
    (SELECT COUNT(*) FROM classes) AS total_classes,
    (SELECT COUNT(*) FROM subjects) AS total_subjects,
    (SELECT COUNT(*) FROM lessons) AS total_lessons;


-- ============================================
-- END OF BUSINESS ANALYSIS
-- ============================================
