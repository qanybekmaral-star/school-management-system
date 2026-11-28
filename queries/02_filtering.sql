
-- 1. Find students from class 1
SELECT *
FROM students
WHERE class_id = 1;

-- 2. Find female students
SELECT *
FROM students
WHERE gender = 'Female';

-- 3. Find students from classes 1 and 2
SELECT *
FROM students
WHERE class_id IN (1, 2);

-- 4. Find students born after January 1, 2010
SELECT *
FROM students
WHERE date_of_birth > '2010-01-01';

-- 5. Find students born between 2010 and 2011
SELECT *
FROM students
WHERE date_of_birth BETWEEN '2010-01-01' AND '2011-12-31';

-- 6. Find students whose first name starts with A
SELECT *
FROM students
WHERE first_name LIKE 'A%';

-- 7. Find students whose last name ends with 'ova'
SELECT *
FROM students
WHERE last_name LIKE '%ova';

-- 8. Find teachers whose names contain 'a'
SELECT *
FROM teachers
WHERE first_name LIKE '%a%';

-- 9. Find students who have an email address
SELECT *
FROM students
WHERE email IS NOT NULL;

-- 10. Find students without a phone number
SELECT *
FROM students
WHERE phone IS NULL;

-- 11. Find payments greater than 25000
SELECT *
FROM payments
WHERE amount > 25000;

-- 12. Find pending payments
SELECT *
FROM payments
WHERE payment_status = 'Pending';

-- 13. Find students from class 1 born after March 1, 2010
SELECT *
FROM students
WHERE class_id = 1
AND date_of_birth > '2010-03-01';

-- 14. Find pending homework submissions
SELECT *
FROM homework_submissions
WHERE submission_status = 'Pending';

-- 15. Find grades between 4 and 5
SELECT *
FROM grades
WHERE grade_value BETWEEN 4 AND 5;

-- 16. Find lessons conducted in September 2026
SELECT *
FROM lessons
WHERE lesson_date BETWEEN '2026-09-01' AND '2026-09-30';

-- 17. Find students who are not in class 1
SELECT *
FROM students
WHERE class_id <> 1;

-- 18. Find payments between 20000 and 30000
SELECT *
FROM payments
WHERE amount BETWEEN 20000 AND 30000;

-- ============================================
-- END OF FILTERING QUERIES
-- ============================================
