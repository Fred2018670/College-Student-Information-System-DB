-- Step 02B_import_students: Generate 400 dummy student records via Mockaroo matching the Students schema.
-- Export the data from Mockaroo as a CSV/SQL file and import it directly into the [dbo].[Students] table.
-- Ensure program_id values in the generated data align with valid IDs from the Programs table.

--verify all 400 records have been imported

SELECT COUNT(*) AS Students
FROM dbo.students
