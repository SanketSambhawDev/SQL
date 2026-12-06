-- ============================================
-- SQL DATE AND TIME FUNCTIONS
-- MySQL
-- ============================================

-- Create EMPLOYEE table

CREATE TABLE EMPLOYEE (
    EMP_ID INT PRIMARY KEY,
    EMP_NAME VARCHAR(50),
    DEPT_ID INT,
    SALARY DECIMAL(10,2),
    JOIN_DATE DATE
);


-- Insert sample data

INSERT INTO EMPLOYEE
(EMP_ID, EMP_NAME, DEPT_ID, SALARY, JOIN_DATE)
VALUES
(1, 'Rahul', 10, 30000, '2022-05-10'),
(2, 'Priya', 20, 45000, '2023-09-12'),
(3, 'Aman', 10, 55000, '2024-01-20'),
(4, 'Neha', 30, 25000, '2021-12-05'),
(5, 'Karan', 40, 18000, '2025-03-15'),
(6, 'Ravi', 20, 40000, '2020-07-22'),
(7, 'Sneha', 30, 35000, '2023-11-08'),
(8, 'Arjun', 10, 22000, '2022-02-18'),
(9, 'Pooja', 40, 60000, '2019-06-30'),
(10, 'Vikram', 20, 28000, '2024-08-25');


-- View all records

SELECT *
FROM EMPLOYEE;


-- ============================================
-- 1. CURDATE()
-- Returns the current date.
-- Format: YYYY-MM-DD
-- ============================================

SELECT CURDATE();


-- ============================================
-- 2. CURTIME()
-- Returns the current time.
-- ============================================

SELECT CURTIME();


-- ============================================
-- 3. NOW()
-- Returns the current date and time.
-- ============================================

SELECT NOW();


-- CURRENT_TIMESTAMP() is a synonym for NOW().

SELECT CURRENT_TIMESTAMP();


-- ============================================
-- 4. YEAR()
-- Extracts the year from a date.
-- ============================================

SELECT EMP_NAME, YEAR(JOIN_DATE)
FROM EMPLOYEE;


-- ============================================
-- 5. MONTH()
-- Extracts the month number from a date.
-- Returns a number from 1 to 12.
-- ============================================

SELECT EMP_NAME, MONTH(JOIN_DATE)
FROM EMPLOYEE;


-- ============================================
-- 6. DAY()
-- Extracts the day of the month from a date.
-- Returns a number from 1 to 31.
-- ============================================

SELECT EMP_NAME, DAY(JOIN_DATE)
FROM EMPLOYEE;


-- ============================================
-- 7. DATE()
-- Extracts the date part from a datetime value.
-- ============================================

SELECT DATE(NOW());


-- ============================================
-- 8. DATEDIFF()
-- Calculates the difference between two dates
-- in days.
-- Syntax: DATEDIFF(date1, date2)
-- Calculates: date1 - date2
-- ============================================

SELECT DATEDIFF('2026-12-06', '2026-12-01');


-- Calculate days worked by each employee

SELECT EMP_NAME,
       DATEDIFF(CURDATE(), JOIN_DATE) AS DAYS_WORKED
FROM EMPLOYEE;


-- ============================================
-- 9. DATE_ADD()
-- Adds a specified interval to a date.
-- Syntax: DATE_ADD(date, INTERVAL value unit)
-- ============================================

-- Add 15 days

SELECT DATE_ADD('2026-12-06', INTERVAL 15 DAY);


-- Add 29 months

SELECT DATE_ADD('2026-09-12', INTERVAL 29 MONTH);


-- Add 2 years

SELECT DATE_ADD('2026-12-06', INTERVAL 2 YEAR);


-- ============================================
-- 10. DATE_SUB()
-- Subtracts a specified interval from a date.
-- Syntax: DATE_SUB(date, INTERVAL value unit)
-- ============================================

-- Subtract 10 days

SELECT DATE_SUB('2026-12-06', INTERVAL 10 DAY);


-- Subtract 29 months

SELECT DATE_SUB('2026-09-12', INTERVAL 29 MONTH);


-- Subtract 1 year

SELECT DATE_SUB('2026-12-06', INTERVAL 1 YEAR);


-- ============================================
-- IMPORTANT NOTES
-- ============================================

-- MySQL date format: YYYY-MM-DD

-- Date values written directly in queries
-- should be enclosed in single quotes.

-- YEAR() extracts the year.
-- MONTH() extracts the month number.
-- DAY() extracts the day of the month.

-- DATE() extracts the date part from datetime.

-- DATEDIFF(date1, date2) calculates the
-- difference in days: date1 - date2.

-- DATE_ADD() adds an interval to a date.
-- DATE_SUB() subtracts an interval from a date.

-- Use DAY, MONTH, YEAR, HOUR, MINUTE,
-- SECOND as interval units.

-- Use MONTH, not MONTHS, in MySQL interval syntax.

-- NOW() and CURRENT_TIMESTAMP() are equivalent
-- in MySQL and return date and time.