-- Step 03 - Creating Professional views

-- View 1: GPA Calculation view

CREATE VIEW vw_StudentGPA
AS
SELECT
    sg.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    ROUND(AVG(sg.grade_points), 2) AS GPA
FROM StudentGrades sg
INNER JOIN Students s
    ON sg.student_id = s.student_id
GROUP BY
    sg.student_id,
    s.first_name,
    s.last_name;

-- View 2: Student Transcript View
CREATE VIEW vw_StudentTranscript
AS
SELECT
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    c.course_code,
    c.course_name,
    sg.grade,
    sg.grade_points,
    sg.status,
    co.academic_year,
    co.semester
FROM StudentGrades sg
INNER JOIN Students s
    ON sg.student_id = s.student_id
INNER JOIN CourseOfferings co
    ON sg.offering_id = co.offering_id
INNER JOIN Courses c
    ON co.course_id = c.course_id;

-- View 3: Lecturer Workload View
CREATE VIEW vw_LecturerWorkload
AS
SELECT
    l.lecturer_id,
    l.name AS lecturer_name,
    COUNT(co.offering_id) AS total_course_offerings
FROM Lecturers l
LEFT JOIN CourseOfferings co
    ON l.lecturer_id = co.lecturer_id
GROUP BY
    l.lecturer_id,
    l.name;

-- View 4: Attendance Summary View
CREATE VIEW vw_AttendanceSummary
AS
SELECT
    student_id,
    COUNT(*) AS total_sessions,
    SUM(CASE WHEN status = 'Present' THEN 1 ELSE 0 END) AS present_count,
    SUM(CASE WHEN status = 'Absent' THEN 1 ELSE 0 END) AS absent_count,
    ROUND(
        SUM(CASE WHEN status = 'Present' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS attendance_percentage
FROM Attendance
GROUP BY student_id;

-- View 5: Department Performance View
CREATE VIEW vw_DepartmentPerformance
AS
SELECT
    d.department_name,
    ROUND(AVG(sg.grade_points),2) AS average_gpa,
    COUNT(DISTINCT sg.student_id) AS total_students
FROM StudentGrades sg
INNER JOIN Students s
    ON sg.student_id = s.student_id
INNER JOIN Programs p
    ON s.program_id = p.program_id
INNER JOIN Departments d
    ON p.department_id = d.department_id

GROUP BY d.department_name;

