
-- 1. Count all students
SELECT COUNT(*) AS total_students
FROM students;


-- 2. Count all teachers
SELECT COUNT(*) AS total_teachers
FROM teachers;


-- 3. Count all classes
SELECT COUNT(*) AS total_classes
FROM classes;


-- 4. Calculate the average student grade
SELECT ROUND(AVG(grade_value), 2) AS average_grade
FROM grades;


-- 5. Find the highest student grade
SELECT MAX(grade_value) AS highest_grade
FROM grades;


-- 6. Find the lowest student grade
SELECT MIN(grade_value) AS lowest_grade
FROM grades;


-- 7. Calculate total payment amount
SELECT SUM(amount) AS total_payments
FROM payments;


-- 8. Calculate average payment amount
SELECT ROUND(AVG(amount), 2) AS average_payment
FROM payments;


-- 9. Count students in each class
SELECT
    class_id,
    COUNT(*) AS student_count
FROM students
GROUP BY class_id
ORDER BY class_id;


-- 10. Calculate average grade for each student
SELECT
    student_id,
    ROUND(AVG(grade_value), 2) AS average_grade
FROM grades
GROUP BY student_id
ORDER BY average_grade DESC;


-- 11. Count students by gender
SELECT
    gender,
    COUNT(*) AS total_students
FROM students
GROUP BY gender;


-- 12. Calculate total payments by status
SELECT
    payment_status,
    SUM(amount) AS total_amount
FROM payments
GROUP BY payment_status;


-- 13. Count attendance records by status
SELECT
    attendance_status,
    COUNT(*) AS attendance_count
FROM attendance
GROUP BY attendance_status;


-- 14. Count homework submissions by status
SELECT
    submission_status,
    COUNT(*) AS submission_count
FROM homework_submissions
GROUP BY submission_status;


-- 15. Find classes with more than 2 students
SELECT
    class_id,
    COUNT(*) AS student_count
FROM students
GROUP BY class_id
HAVING COUNT(*) > 2;


-- 16. Find students with an average grade
-- greater than or equal to 4
SELECT
    student_id,
    ROUND(AVG(grade_value), 2) AS average_grade
FROM grades
GROUP BY student_id
HAVING AVG(grade_value) >= 4
ORDER BY average_grade DESC;


-- 17. Find payment statuses with total amount
-- greater than 100000
SELECT
    payment_status,
    SUM(amount) AS total_amount
FROM payments
GROUP BY payment_status
HAVING SUM(amount) > 100000;


-- 18. Count lessons by schedule
SELECT
    schedule_id,
    COUNT(*) AS total_lessons
FROM lessons
GROUP BY schedule_id
ORDER BY total_lessons DESC;


-- ============================================
-- END OF AGGREGATION QUERIES
-- ============================================
