
-- =========================================
-- SQL AGGREGATE FUNCTIONS
-- COUNT, SUM, AVG, MIN, MAX
-- =========================================

-- 1. COUNT(*): Count all rows
SELECT COUNT(*)
FROM EMPLOYEE;


-- 2. COUNT(column): Count non-NULL values
SELECT COUNT(SALARY)
FROM EMPLOYEE;


-- 3. COUNT with WHERE
-- Count employees earning more than 25000
SELECT COUNT(*)
FROM EMPLOYEE
WHERE SALARY > 25000;


-- 4. SUM(): Calculate total salary
SELECT SUM(SALARY)
FROM EMPLOYEE;


-- 5. SUM with WHERE
-- Total salary of employees earning more than 25000
SELECT SUM(SALARY)
FROM EMPLOYEE
WHERE SALARY > 25000;


-- 6. AVG(): Calculate average salary
SELECT AVG(SALARY)
FROM EMPLOYEE;


-- 7. AVG with WHERE
-- Average salary of employees earning more than 25000
SELECT AVG(SALARY)
FROM EMPLOYEE
WHERE SALARY > 25000;


-- 8. MIN(): Find the lowest salary
SELECT MIN(SALARY)
FROM EMPLOYEE;


-- 9. MAX(): Find the highest salary
SELECT MAX(SALARY)
FROM EMPLOYEE;


-- 10. MIN with WHERE
SELECT MIN(SALARY)
FROM EMPLOYEE
WHERE SALARY > 25000;


-- 11. MAX with WHERE
SELECT MAX(SALARY)
FROM EMPLOYEE
WHERE SALARY > 25000;


-- 12. Multiple aggregate functions in one query
SELECT
    COUNT(*) AS TOTAL_EMPLOYEES,
    SUM(SALARY) AS TOTAL_SALARY,
    AVG(SALARY) AS AVERAGE_SALARY,
    MIN(SALARY) AS LOWEST_SALARY,
    MAX(SALARY) AS HIGHEST_SALARY
FROM EMPLOYEE;
