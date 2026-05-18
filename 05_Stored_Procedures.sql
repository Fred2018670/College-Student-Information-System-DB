
-- Step 05 - Stored Procedures

-- Procedure 1 - Get Student Transcript
CREATE PROCEDURE sp_GetStudentTranscript
    @StudentID INT
AS
BEGIN
    SELECT *
    FROM vw_StudentTranscript
    WHERE student_id = @StudentID;
END;

-- usage
EXEC sp_GetStudentTranscript 1;

-- Procedure 2 - Get Student GPA
CREATE PROCEDURE sp_GetStudentGPA
    @StudentID INT
AS
BEGIN
    SELECT *
    FROM vw_StudentGPA
    WHERE student_id = @StudentID;
END;

-- Procedure 3 - Attendance Warning Students
CREATE PROCEDURE sp_AttendanceWarning
AS
BEGIN
    SELECT
        s.student_id,
        CONCAT(s.first_name,' ',s.last_name) AS student_name,
        a.attendance_percentage
    FROM vw_AttendanceSummary a
    INNER JOIN Students s
        ON a.student_id = s.student_id
    WHERE a.attendance_percentage < 75;
END;

-- Procedure 4 - Top Students
CREATE PROCEDURE sp_TopStudents
AS
BEGIN
    SELECT TOP 10 *
    FROM vw_StudentGPA
    ORDER BY GPA DESC;
END;

-- Procedure 5 - Department Performance
CREATE PROCEDURE sp_DepartmentPerformance
AS
BEGIN
    SELECT *
    FROM vw_DepartmentPerformance
    ORDER BY average_gpa DESC;
END;



