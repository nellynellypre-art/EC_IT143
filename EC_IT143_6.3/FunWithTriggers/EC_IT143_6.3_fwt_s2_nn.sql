-- Step 2: Begin creating an answer.
-- I believe SQL Server can do automatic actions through triggers.
-- A trigger watches for changes and then performs actions without the user needing to remember.

-- If I want:
--   1) LastModifiedDate
--   2) LastModifiedBy
-- I need:
--   - Columns to store that info.
--   - An AFTER UPDATE trigger to populate them.

-- Next step: research the correct syntax for AFTER UPDATE triggers.
