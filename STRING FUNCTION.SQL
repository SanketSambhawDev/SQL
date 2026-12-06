-- Create EMPLOYEE table

CREATE TABLE EMPLOYEE (
    EMP_ID INT PRIMARY KEY,
    EMP_NAME VARCHAR(50),
    DEPT_ID INT,
    SALARY DECIMAL(10,2)
);


-- Insert sample data

INSERT INTO EMPLOYEE
(EMP_ID, EMP_NAME, DEPT_ID, SALARY)
VALUES
(1, 'Rahul', 10, 30000),
(2, 'Priya', 20, 45000),
(3, 'Aman', 10, 55000),
(4, 'Neha', 30, 25000),
(5, 'Karan', 40, 18000),
(6, 'Ravi', 20, 40000),
(7, 'Sneha', 30, 35000),
(8, 'Arjun', 10, 22000),
(9, 'Pooja', 40, 60000),
(10, 'Vikram', 20, 28000);


-- View all records

SELECT * FROM EMPLOYEE;


-- 1. UPPER()
-- Convert employee names to uppercase

SELECT UPPER(EMP_NAME)
FROM EMPLOYEE;


-- 2. LOWER()
-- Convert employee names to lowercase

SELECT LOWER(EMP_NAME)
FROM EMPLOYEE;


-- 3. LENGTH()
-- Count bytes in employee names

SELECT EMP_NAME, LENGTH(EMP_NAME)
FROM EMPLOYEE;


-- 4. CHAR_LENGTH()
-- Count characters in employee names

SELECT EMP_NAME, CHAR_LENGTH(EMP_NAME)
FROM EMPLOYEE;


-- 5. CONCAT()
-- Join text with employee names

SELECT CONCAT('Employee: ', EMP_NAME)
FROM EMPLOYEE;


-- 6. SUBSTRING()
-- Extract the first 3 characters of each name

SELECT EMP_NAME, SUBSTRING(EMP_NAME, 1, 3)
FROM EMPLOYEE;


-- 7. TRIM()
-- Remove leading and trailing spaces

SELECT TRIM('   SQL LEARNING   ');


-- 8. REPLACE()
-- Replace SQL with Python in a sentence

SELECT REPLACE('I am learning SQL', 'SQL', 'Python');
