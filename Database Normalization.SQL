-- ============================================
-- DATABASE NORMALIZATION
-- ============================================

-- Normalization is the process of organizing
-- data into tables to reduce duplication
-- and prevent data inconsistency.
--
-- Main goals:
-- 1. Reduce duplicate data.
-- 2. Avoid update anomalies.
-- 3. Avoid insertion anomalies.
-- 4. Avoid deletion anomalies.
--
-- Normal forms:
-- 1NF = First Normal Form
-- 2NF = Second Normal Form
-- 3NF = Third Normal Form


-- ============================================
-- 1NF: FIRST NORMAL FORM
-- ============================================

-- A table is in 1NF when:
--
-- 1. Each cell contains a single atomic value.
-- 2. There are no multiple values in one cell.
-- 3. There are no repeating groups.
--
-- WRONG TABLE:
--
-- STUDENT_ID | STUDENT_NAME | SUBJECTS
-- 1          | Rahul        | SQL, Python
-- 2          | Priya        | Python, Java
--
-- SUBJECTS contains multiple values in one cell.
-- This violates 1NF.


-- CORRECT 1NF TABLE:
--
-- STUDENT_ID | STUDENT_NAME | SUBJECT
-- 1          | Rahul        | SQL
-- 1          | Rahul        | Python
-- 2          | Priya        | Python
-- 2          | Priya        | Java
--
-- Each cell now contains one value.


-- Create a 1NF table

CREATE TABLE STUDENT_SUBJECT_1NF (
    STUDENT_ID INT,
    STUDENT_NAME VARCHAR(50),
    SUBJECT VARCHAR(50)
);

INSERT INTO STUDENT_SUBJECT_1NF
VALUES
(1, 'Rahul', 'SQL'),
(1, 'Rahul', 'Python'),
(2, 'Priya', 'Python'),
(2, 'Priya', 'Java');

SELECT *
FROM STUDENT_SUBJECT_1NF;


-- ============================================
-- 2NF: SECOND NORMAL FORM
-- ============================================

-- A table is in 2NF when:
--
-- 1. It is already in 1NF.
-- 2. Every non-key column depends on the
--    WHOLE primary key.
--
-- 2NF removes PARTIAL DEPENDENCY.
--
-- Partial dependency means:
-- A non-key column depends on only part
-- of a composite primary key.


-- Example:
--
-- STUDENT_ID | SUBJECT | STUDENT_NAME
--
-- Composite primary key:
-- (STUDENT_ID, SUBJECT)
--
-- STUDENT_NAME depends only on STUDENT_ID,
-- not on the whole composite key.
--
-- Therefore, this table violates 2NF.


-- CORRECT DESIGN FOR 2NF:
--
-- STUDENT TABLE
-- STUDENT_ID (PK) | STUDENT_NAME
--
-- STUDENT_SUBJECT TABLE
-- STUDENT_ID (FK) | SUBJECT
--
-- Student information is stored separately.


-- Create STUDENT table

CREATE TABLE STUDENT (
    STUDENT_ID INT PRIMARY KEY,
    STUDENT_NAME VARCHAR(50)
);

INSERT INTO STUDENT
VALUES
(1, 'Rahul'),
(2, 'Priya');


-- Create STUDENT_SUBJECT table

CREATE TABLE STUDENT_SUBJECT (
    STUDENT_ID INT,
    SUBJECT VARCHAR(50),

    PRIMARY KEY (STUDENT_ID, SUBJECT),

    FOREIGN KEY (STUDENT_ID)
    REFERENCES STUDENT(STUDENT_ID)
);

INSERT INTO STUDENT_SUBJECT
VALUES
(1, 'SQL'),
(1, 'Python'),
(2, 'Python'),
(2, 'Java');

SELECT *
FROM STUDENT;

SELECT *
FROM STUDENT_SUBJECT;


-- ============================================
-- 3NF: THIRD NORMAL FORM
-- ============================================

-- A table is in 3NF when:
--
-- 1. It is already in 2NF.
-- 2. There is no transitive dependency.
--
-- Transitive dependency means:
-- A non-key column depends on another
-- non-key column instead of directly
-- depending on the primary key.


-- Example:
--
-- STUDENT_ID | STUDENT_NAME | DEPT_ID | DEPT_NAME
--
-- STUDENT_ID is the primary key.
--
-- STUDENT_ID determines DEPT_ID.
-- DEPT_ID determines DEPT_NAME.
--
-- Therefore, DEPT_NAME depends indirectly
-- on STUDENT_ID through DEPT_ID.
--
-- This is a transitive dependency.
-- The table violates 3NF.


-- CORRECT DESIGN FOR 3NF:
--
-- STUDENT TABLE
-- STUDENT_ID (PK)
-- STUDENT_NAME
-- DEPT_ID (FK)
--
-- DEPARTMENT TABLE
-- DEPT_ID (PK)
-- DEPT_NAME
--
-- Department information is stored
-- separately from student information.


-- Create DEPARTMENT table

CREATE TABLE DEPARTMENT (
    DEPT_ID INT PRIMARY KEY,
    DEPT_NAME VARCHAR(50)
);

INSERT INTO DEPARTMENT
VALUES
(10, 'IT'),
(20, 'HR');


-- Create STUDENT table with department relationship

CREATE TABLE STUDENT_3NF (
    STUDENT_ID INT PRIMARY KEY,
    STUDENT_NAME VARCHAR(50),
    DEPT_ID INT,

    FOREIGN KEY (DEPT_ID)
    REFERENCES DEPARTMENT(DEPT_ID)
);

INSERT INTO STUDENT_3NF
VALUES
(1, 'Rahul', 10),
(2, 'Priya', 20);


-- View student and department information

SELECT STUDENT_3NF.STUDENT_NAME,
       DEPARTMENT.DEPT_NAME
FROM STUDENT_3NF
INNER JOIN DEPARTMENT
ON STUDENT_3NF.DEPT_ID = DEPARTMENT.DEPT_ID;


-- ============================================
-- NORMALIZATION SUMMARY
-- ============================================

-- 1NF:
-- One atomic value per cell.
-- No repeating groups.

-- 2NF:
-- Must be in 1NF.
-- No partial dependency.
-- Every non-key column depends on
-- the whole candidate key.

-- 3NF:
-- Must be in 2NF.
-- No transitive dependency.
-- Non-key columns should depend on
-- the key, the whole key, and nothing
-- but the key.