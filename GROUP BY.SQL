
-- =========================================
-- SQL GROUP BY + AGGREGATE FUNCTIONS
-- =========================================

-- 1. Count employees in each department
SELECT DEPARTMENT, COUNT(*)
FROM EMPLOYEE
GROUP BY DEPARTMENT;


-- 2. Total salary in each department
SELECT DEPARTMENT, SUM(SALARY)
FROM EMPLOYEE
GROUP BY DEPARTMENT;


-- 3. Average salary in each department
SELECT DEPARTMENT, AVG(SALARY)
FROM EMPLOYEE
GROUP BY DEPARTMENT;


-- 4. Highest salary in each department
SELECT DEPARTMENT, MAX(SALARY)
FROM EMPLOYEE
GROUP BY DEPARTMENT;


-- 5. Lowest salary in each department
SELECT DEPARTMENT, MIN(SALARY)
FROM EMPLOYEE
GROUP BY DEPARTMENT;


-- 6. All aggregate functions grouped by department
SELECT
    DEPARTMENT,
    COUNT(*) AS EMPLOYEE_COUNT,
    SUM(SALARY) AS TOTAL_SALARY,
    AVG(SALARY) AS AVERAGE_SALARY,
    MAX(SALARY) AS HIGHEST_SALARY,
    MIN(SALARY) AS LOWEST_SALARY
FROM EMPLOYEE
GROUP BY DEPARTMENT;

