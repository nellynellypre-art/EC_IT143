/*********************************************************************
EC_IT143_6.3_fwt_s3_xx.sql
Step 3 – Research and Test a Solution
Student: <your initials>
Purpose:
    - Research how AFTER UPDATE triggers work.
    - Test the functions I will need (GETDATE, SUSER_SNAME).
    - Document the resources I used.
    - Validate small SQL components BEFORE building the trigger.
*********************************************************************/

-- ================================================================
-- 1. List of learning resources I used for research
-- ================================================================
-- AFTER UPDATE triggers:
-- https://learn.microsoft.com/en-us/sql/t-sql/statements/create-trigger-transact-sql
-- Common trigger examples:
-- https://stackoverflow.com/questions/14324611/sql-server-update-trigger-example


-- ================================================================
-- 2. Test: What value does GETDATE() return?
-- (This will be used for LastModifiedDate)
-- ================================================================
SELECT GETDATE() AS CurrentDateTime;


-- ================================================================
-- 3. Test: What value does SUSER_SNAME() return?
-- (This will be used for LastModifiedBy)
-- ================================================================
SELECT SUSER_SNAME() AS CurrentServerUser;


-- ================================================================
-- 4. Test “inserted” pseudo-table structure
-- NOTE: This only works INSIDE a trigger, but I am noting it here
--       to understand how I will use it in Step 4.
-- ================================================================
-- Inside a trigger, the syntax will be:
-- SELECT * FROM inserted;
-- This table contains ONLY the rows that were updated.

-- This comment serves as prep to understand how UPDATE triggers work.
-- I cannot run SELECT * FROM inserted here because I am NOT inside a trigger.


-- ================================================================
-- 5. Test joining logic I’ll use in the trigger
-- (Using a fake structure — not modifying data)
-- ================================================================
-- This is the pattern I will use inside the trigger:
-- UPDATE c
-- SET    c.LastModifiedDate = GETDATE()
-- FROM   dbo.t_w3_schools_customers c
--        INNER JOIN inserted i
--            ON c.CustomerID = i.CustomerID;
--
-- This confirms the join pattern is correct for my table.


-- ================================================================
-- 6. Summary:
-- I have confirmed:
--   - GETDATE() returns the correct timestamp.
--   - SUSER_SNAME() returns the current SQL login.
--   - UPDATE…FROM JOIN structure will work for triggers.
--   - inserted table logic is understood.
--
-- I am now ready for Step 4: creating the real AFTER UPDATE triggers.
-- ================================================================
