-- ============================================
-- SQL TRANSACTIONS
-- ============================================

-- A transaction is a group of SQL operations
-- treated as one unit of work.
--
-- It helps ensure that related changes happen
-- together and the database remains consistent.
--
-- Example:
-- Bank transfer:
-- 1. Deduct money from Rahul.
-- 2. Add money to Priya.
--
-- Both operations should succeed together.


-- ============================================
-- TRANSACTION COMMANDS
-- ============================================

-- START TRANSACTION:
-- Begins a transaction.

-- COMMIT:
-- Saves the changes made in the transaction.

-- ROLLBACK:
-- Cancels uncommitted changes made in
-- the current transaction.

-- BEGIN is also used to start a transaction
-- in MySQL.


-- ============================================
-- CREATE BANK TABLE
-- ============================================

CREATE TABLE BANK (
    ACCOUNT_ID INT PRIMARY KEY,
    NAME VARCHAR(50),
    BALANCE DECIMAL(10,2)
) ENGINE = InnoDB;


-- Insert sample data

INSERT INTO BANK
VALUES
(1, 'Rahul', 5000),
(2, 'Priya', 3000);


-- View account balances

SELECT *
FROM BANK;


-- ============================================
-- EXAMPLE 1: COMMIT
-- ============================================

-- Transfer 500 from Rahul to Priya.

START TRANSACTION;

-- Deduct 500 from Rahul

UPDATE BANK
SET BALANCE = BALANCE - 500
WHERE ACCOUNT_ID = 1;

-- Add 500 to Priya

UPDATE BANK
SET BALANCE = BALANCE + 500
WHERE ACCOUNT_ID = 2;

-- Save both changes

COMMIT;

-- Check updated balances

SELECT *
FROM BANK;


-- Expected balances after COMMIT:
-- Rahul = 4500
-- Priya = 3500


-- ============================================
-- EXAMPLE 2: ROLLBACK
-- ============================================

START TRANSACTION;

-- Deduct 1000 from Rahul

UPDATE BANK
SET BALANCE = BALANCE - 1000
WHERE ACCOUNT_ID = 1;

-- Check the temporary balance

SELECT *
FROM BANK;

-- Cancel the transaction

ROLLBACK;

-- Check balances again

SELECT *
FROM BANK;

-- The deducted 1000 is restored because
-- the transaction was rolled back.


-- ============================================
-- IMPORTANT NOTES
-- ============================================

-- COMMIT and ROLLBACK are alternatives
-- to finish a transaction.

-- ROLLBACK cannot undo changes after COMMIT.

-- START TRANSACTION begins a transaction.
-- BEGIN can also be used in MySQL.

-- Transactions are useful in:
-- Banking systems
-- Online shopping
-- Ticket booking
-- Inventory management

-- In MySQL, transactional tables should use
-- a storage engine such as InnoDB.

-- Note:
-- CREATE TABLE and other DDL statements can
-- cause implicit commits in MySQL.
-- Create tables before starting transactions.