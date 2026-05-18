-- Step 03 - Professional SQL Queries

-- Query 1 - Top Performing Students
SELECT TOP 10 *
FROM vw_StudentGPA
ORDER BY GPA DESC;

-- Query 2 - Students on Academic Warning
SELECT *
FROM vw_StudentGPA
WHERE GPA < 1.5;

-- Query 3 - Attendance Warning Report
SELECT
    s.student_id,
    CONCAT(s.first_name,' ',s.last_name) AS student_name,
    a.attendance_percentage
FROM vw_AttendanceSummary a
INNER JOIN Students s
    ON a.student_id = s.student_id
WHERE a.attendance_percentage < 75;

-- Query 4 - Failed Unit Analysis
SELECT
    c.course_code,
    c.course_name,
    COUNT(*) AS total_failures
FROM StudentGrades sg
INNER JOIN CourseOfferings co
    ON sg.offering_id = co.offering_id
INNER JOIN Courses c
    ON co.course_id = c.course_id
WHERE sg.grade = 'F'
GROUP BY
    c.course_code,
    c.course_name
ORDER BY total_failures DESC;

-- Query 5 - Lecturer Workload Report
SELECT *
FROM vw_LecturerWorkload
ORDER BY total_course_offerings DESC;

-- Query 6 - Department Performance Dashboard
SELECT *
FROM vw_DepartmentPerformance
ORDER BY average_gpa DESC;

-- Query 7 - Student Transcript example for 1 student
SELECT *
FROM vw_StudentTranscript
WHERE student_id = 1;

-- Query 8 - Enrollment Statistics
SELECT
    academic_year,
    semester,
    COUNT(*) AS total_enrollments
FROM Enrollments
GROUP BY
    academic_year,
    semester
ORDER BY academic_year;

-- Query 9 - Grade Distribution
SELECT
    grade,
    COUNT(*) AS total_students,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM StudentGrades),
        2
    ) AS percentage
FROM StudentGrades
GROUP BY grade
ORDER BY grade;

-- Query 10 - Most Popular Courses
SELECT TOP 10
    c.course_code,
    c.course_name,
    COUNT(e.enrollment_id) AS total_students
FROM Enrollments e
INNER JOIN CourseOfferings co
    ON e.offering_id = co.offering_id
INNER JOIN Courses c
    ON co.course_id = c.course_id
GROUP BY
    c.course_code,
    c.course_name
ORDER BY total_students DESC;
