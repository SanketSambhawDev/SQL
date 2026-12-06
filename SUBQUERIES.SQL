
-- Subquery: employees earning more than Rahul

SELECT EMP_NAME, SALARY
FROM EMPLOYEE
WHERE SALARY > (
    SELECT SALARY
    FROM EMPLOYEE
    WHERE EMP_NAME = 'Rahul'
);


-- Employees earning the same salary as Rahul

SELECT EMP_NAME, SALARY
FROM EMPLOYEE
WHERE SALARY = (
    SELECT SALARY
    FROM EMPLOYEE
    WHERE EMP_NAME = 'Rahul'
);


-- Employees earning less than the average salary

SELECT EMP_NAME, SALARY
FROM EMPLOYEE
WHERE SALARY < (
    SELECT AVG(SALARY)
    FROM EMPLOYEE
);


-- Subquery with IN
-- Employees belonging to IT or HR

SELECT EMP_NAME
FROM EMPLOYEE
WHERE DEPT_ID IN (
    SELECT DEPT_ID
    FROM DEPARTMENT
    WHERE DEPARTMENT IN ('IT', 'HR')
);


-- Subquery with NOT IN
-- Employees not belonging to IT or HR

SELECT EMP_NAME
FROM EMPLOYEE
WHERE DEPT_ID NOT IN (
    SELECT DEPT_ID
    FROM DEPARTMENT
    WHERE DEPARTMENT IN ('IT', 'HR')
);
