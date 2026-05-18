-- INSERT Transaction Data into 5 tables 

USE CollegeStudentInformationSystemDB;
GO

BEGIN TRY

    BEGIN TRANSACTION;

-- Step 10: Insert Enrollments data

WITH RandomPairs AS (
    SELECT s.student_id, co.offering_id, co.semester, co.academic_year,
           ROW_NUMBER() OVER (PARTITION BY s.student_id, co.offering_id ORDER BY NEWID()) AS rn
    FROM Students s
    CROSS JOIN CourseOfferings co
)
INSERT INTO Enrollments (student_id, offering_id, enrollment_date, semester, academic_year)
SELECT TOP 2000 student_id, offering_id,
    DATEADD(DAY, ABS(CHECKSUM(NEWID())) % 30, CASE semester WHEN 1 THEN CAST(LEFT(academic_year,4) + '-01-10' AS DATE) ELSE CAST(LEFT(academic_year,4) + '-08-10' AS DATE) END),
    semester, academic_year
FROM RandomPairs WHERE rn = 1
ORDER BY NEWID();

-- Step 11: Insert Attendance data

INSERT INTO Attendance (student_id, offering_id, attendance_date, status)
SELECT e.student_id, e.offering_id,
    DATEADD(DAY, v.session_no * 7 + ABS(CHECKSUM(NEWID())) % 3, CASE e.semester WHEN 1 THEN CAST(LEFT(e.academic_year,4) + '-01-15' AS DATE) ELSE CAST(LEFT(e.academic_year,4) + '-08-15' AS DATE) END),
    CASE WHEN RAND(CHECKSUM(NEWID())) < 0.85 THEN 'Present' WHEN RAND(CHECKSUM(NEWID())) < 0.95 THEN 'Absent' ELSE 'Late' END
FROM Enrollments e
CROSS JOIN (VALUES (1),(2),(3),(4),(5)) v(session_no);

-- Step 12: Insert Assessments data

INSERT INTO Assessments (offering_id, assessment_name, assessment_type, max_score, weight_percentage, assessment_date)
SELECT offering_id, 'CAT 1', 'Continuous Assessment Test', 30, 20, DATEADD(DAY, ABS(CHECKSUM(NEWID())) % 30, '2025-02-01') FROM CourseOfferings
UNION ALL
SELECT offering_id, 'CAT 2', 'Continuous Assessment Test', 30, 20, DATEADD(DAY, ABS(CHECKSUM(NEWID())) % 30, '2025-03-01') FROM CourseOfferings
UNION ALL
SELECT offering_id, 'Assignment', 'Assignment', 10, 10, DATEADD(DAY, ABS(CHECKSUM(NEWID())) % 30, '2025-03-15') FROM CourseOfferings
UNION ALL
SELECT offering_id, 'Final Exam', 'Main Examination', 100, 50, DATEADD(DAY, ABS(CHECKSUM(NEWID())) % 30, '2025-04-01') FROM CourseOfferings;

-- Step 13: Insert AssessmentScores data

INSERT INTO AssessmentScores (assessment_id, student_id, score, remarks)
SELECT TOP 8000 
    a.assessment_id, 
    e.student_id,
    ROUND(CASE 
        WHEN RAND(CHECKSUM(NEWID())) < 0.10 THEN a.max_score * (0.80 + RAND(CHECKSUM(NEWID())) * 0.20)
        WHEN RAND(CHECKSUM(NEWID())) < 0.40 THEN a.max_score * (0.65 + RAND(CHECKSUM(NEWID())) * 0.15)
        WHEN RAND(CHECKSUM(NEWID())) < 0.75 THEN a.max_score * (0.50 + RAND(CHECKSUM(NEWID())) * 0.15)
        WHEN RAND(CHECKSUM(NEWID())) < 0.90 THEN a.max_score * (0.40 + RAND(CHECKSUM(NEWID())) * 0.10)
        ELSE a.max_score * (RAND(CHECKSUM(NEWID())) * 0.40)
    END, 2),
    CASE 
        WHEN RAND(CHECKSUM(NEWID())) < 0.80 THEN 'Good'
        WHEN RAND(CHECKSUM(NEWID())) < 0.95 THEN 'Average'
        ELSE 'Needs Improvement'
    END
FROM Assessments a
INNER JOIN CourseOfferings co ON a.offering_id = co.offering_id
INNER JOIN Enrollments e ON co.offering_id = e.offering_id
ORDER BY NEWID();

-- Step 14: Insert StudentGrades data

INSERT INTO StudentGrades (student_id, offering_id, grade, grade_points, status, attempt_number)
SELECT 
    e.student_id, 
    e.offering_id, 
    g.grade,
    CASE g.grade WHEN 'A' THEN 4.0 WHEN 'B' THEN 3.0 WHEN 'C' THEN 2.0 WHEN 'D' THEN 1.0 ELSE 0.0 END,
    CASE WHEN g.grade = 'F' THEN 'Fail' ELSE 'Pass' END,
    CASE WHEN RAND(CHECKSUM(NEWID())) < 0.95 THEN 1 ELSE 2 END
FROM Enrollments e
CROSS APPLY (
    SELECT CASE 
        WHEN r < 0.10 THEN 'A' WHEN r < 0.40 THEN 'B' 
        WHEN r < 0.75 THEN 'C' WHEN r < 0.90 THEN 'D' ELSE 'F' 
    END AS grade
    FROM (SELECT RAND(CHECKSUM(NEWID())) AS r) x
) g;


COMMIT TRANSACTION;

END TRY

BEGIN CATCH

    ROLLBACK TRANSACTION;

    PRINT 'Error occurred while creating tables.';
    PRINT ERROR_MESSAGE();

END CATCH;
GO
