
-- 1. INNER JOIN
-- Display students with their class names

SELECT
    s.student_id,
    s.first_name,
    s.last_name,
    c.class_name
FROM students s
INNER JOIN classes c
ON s.class_id = c.class_id;


-- 2. LEFT JOIN
-- Display all students and their class information

SELECT
    s.student_id,
    s.first_name,
    s.last_name,
    c.class_name
FROM students s
LEFT JOIN classes c
ON s.class_id = c.class_id;


-- 3. RIGHT JOIN
-- Display all classes and their students

SELECT
    s.first_name,
    s.last_name,
    c.class_name
FROM students s
RIGHT JOIN classes c
ON s.class_id = c.class_id;


-- 4. FULL OUTER JOIN
-- Display all students and all classes

SELECT
    s.first_name,
    s.last_name,
    c.class_name
FROM students s
FULL OUTER JOIN classes c
ON s.class_id = c.class_id;


-- 5. INNER JOIN
-- Display teachers and their subjects

SELECT
    t.first_name,
    t.last_name,
    sub.subject_name
FROM teachers t
INNER JOIN teacher_subjects ts
ON t.teacher_id = ts.teacher_id
INNER JOIN subjects sub
ON ts.subject_id = sub.subject_id;


-- 6. INNER JOIN
-- Display students and their grades

SELECT
    s.first_name,
    s.last_name,
    g.grade_value,
    g.grade_date
FROM students s
INNER JOIN grades g
ON s.student_id = g.student_id;


-- 7. INNER JOIN
-- Display students and attendance information

SELECT
    s.first_name,
    s.last_name,
    a.attendance_status,
    a.lesson_id
FROM students s
INNER JOIN attendance a
ON s.student_id = a.student_id;


-- 8. INNER JOIN
-- Display lessons with their subjects

SELECT
    l.lesson_id,
    l.lesson_date,
    l.topic,
    sub.subject_name
FROM lessons l
INNER JOIN schedules sch
ON l.schedule_id = sch.schedule_id
INNER JOIN subjects sub
ON sch.subject_id = sub.subject_id;


-- 9. INNER JOIN
-- Display lesson schedules with teacher names

SELECT
    sch.schedule_id,
    sch.day_of_week,
    sch.start_time,
    sch.end_time,
    t.first_name,
    t.last_name
FROM schedules sch
INNER JOIN teachers t
ON sch.teacher_id = t.teacher_id;


-- 10. INNER JOIN
-- Display students and their payments

SELECT
    s.first_name,
    s.last_name,
    p.amount,
    p.payment_date,
    p.payment_status
FROM students s
INNER JOIN payments p
ON s.student_id = p.student_id;


-- 11. INNER JOIN
-- Display students and their parents

SELECT
    s.first_name AS student_first_name,
    s.last_name AS student_last_name,
    p.first_name AS parent_first_name,
    p.last_name AS parent_last_name,
    sp.relationship
FROM students s
INNER JOIN student_parents sp
ON s.student_id = sp.student_id
INNER JOIN parents p
ON sp.parent_id = p.parent_id;


-- 12. INNER JOIN
-- Display homework and its lesson information

SELECT
    h.title,
    h.due_date,
    l.topic,
    l.lesson_date
FROM homework h
INNER JOIN lessons l
ON h.lesson_id = l.lesson_id;


-- 13. INNER JOIN
-- Display extracurricular activities and participants

SELECT
    ea.activity_name,
    s.first_name,
    s.last_name
FROM extracurricular_activities ea
INNER JOIN activity_enrollments ae
ON ea.activity_id = ae.activity_id
INNER JOIN students s
ON ae.student_id = s.student_id;


-- 14. LEFT JOIN
-- Display all students and their homework submissions

SELECT
    s.first_name,
    s.last_name,
    hs.submission_status,
    hs.grade
FROM students s
LEFT JOIN homework_submissions hs
ON s.student_id = hs.student_id;


-- 15. SELF JOIN
-- Find pairs of students belonging to the same class

SELECT
    s1.first_name AS student_1,
    s2.first_name AS student_2,
    s1.class_id
FROM students s1
INNER JOIN students s2
ON s1.class_id = s2.class_id
AND s1.student_id < s2.student_id;


-- ============================================
-- END OF JOIN QUERIES
-- ============================================
