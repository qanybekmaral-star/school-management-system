
-- 1. Display all students
SELECT *
FROM students;

-- 2. Display all teachers
SELECT *
FROM teachers;

-- 3. Display all classes
SELECT *
FROM classes;

-- 4. Display all subjects
SELECT *
FROM subjects;

-- 5. Display student names
SELECT first_name, last_name
FROM students;

-- 6. Display student contact information
SELECT first_name, last_name, email, phone
FROM students;

-- 7. Display unique student genders
SELECT DISTINCT gender
FROM students;

-- 8. Display students alphabetically
SELECT *
FROM students
ORDER BY last_name ASC;

-- 9. Display students by date of birth
SELECT first_name, last_name, date_of_birth
FROM students
ORDER BY date_of_birth DESC;

-- 10. Display the first five students
SELECT *
FROM students
LIMIT 5;

-- 11. Display teachers by hire date
SELECT *
FROM teachers
ORDER BY hire_date ASC;

-- 12. Display payments from highest to lowest
SELECT *
FROM payments
ORDER BY amount DESC;

-- ============================================
-- END OF BASIC QUERIES
-- ============================================
