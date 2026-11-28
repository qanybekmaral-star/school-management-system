
-- 1. CASE WHEN
-- Classify students according to their grades

SELECT
    student_id,
    grade_value,
    CASE
        WHEN grade_value = 5 THEN 'Excellent'
        WHEN grade_value = 4 THEN 'Good'
        WHEN grade_value = 3 THEN 'Satisfactory'
        ELSE 'Needs Improvement'
    END AS grade_status
FROM grades;


-- 2. CASE WHEN
-- Classify payments according to their amount

SELECT
    payment_id,
    amount,
    CASE
        WHEN amount >= 30000 THEN 'High Payment'
        WHEN amount >= 25000 THEN 'Medium Payment'
        ELSE 'Low Payment'
    END AS payment_category
FROM payments;


-- 3. CASE WHEN
-- Display attendance descriptions

SELECT
    student_id,
    attendance_status,
    CASE
        WHEN attendance_status = 'Present' THEN 'Student attended'
        WHEN attendance_status = 'Absent' THEN 'Student was absent'
        WHEN attendance_status = 'Late' THEN 'Student arrived late'
        ELSE 'Unknown status'
    END AS attendance_description
FROM attendance;


-- 4. COALESCE
-- Replace missing phone numbers

SELECT
    first_name,
    last_name,
    COALESCE(phone, 'No phone number') AS contact_number
FROM students;


-- 5. COALESCE
-- Replace missing homework grades

SELECT
    homework_id,
    student_id,
    COALESCE(grade, 0) AS final_grade
FROM homework_submissions;


-- 6. UPDATE
-- Change a student's phone number

UPDATE students
SET phone = '87099999999'
WHERE student_id = 1;


-- 7. UPDATE
-- Change a pending payment status

UPDATE payments
SET payment_status = 'Paid'
WHERE student_id = 3
AND payment_status = 'Pending';


-- 8. UPDATE
-- Update a teacher's specialization

UPDATE teachers
SET specialization = 'Advanced Mathematics'
WHERE teacher_id = 1;


-- 9. UPDATE
-- Change a homework submission status

UPDATE homework_submissions
SET submission_status = 'Submitted'
WHERE homework_id = 1
AND student_id = 3;


-- 10. DELETE
-- Delete a specific homework submission

DELETE FROM homework_submissions
WHERE homework_id = 1
AND student_id = 3;


-- 11. DELETE
-- Delete a specific attendance record

DELETE FROM attendance
WHERE student_id = 3
AND lesson_id = 1;


-- 12. Display updated student information

SELECT *
FROM students
WHERE student_id = 1;


-- 13. Display updated payment information

SELECT *
FROM payments
WHERE student_id = 3;


-- 14. Display remaining homework submissions

SELECT *
FROM homework_submissions
ORDER BY homework_id;


-- ============================================
-- END OF CASE, UPDATE AND DELETE QUERIES
-- ============================================
