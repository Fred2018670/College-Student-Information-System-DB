-- INSERT Lookup Data into 8 tables 

USE CollegeStudentInformationSystemDB;
GO

BEGIN TRY

    BEGIN TRANSACTION;

 -- Step 1: Insert Faculties data

INSERT INTO Faculties (faculty_name)
VALUES
('Faculty of Computing and Informatics'),
('Faculty of Business and Economics'),
('Faculty of Engineering'),
('Faculty of Health Sciences'),
('Faculty of Education and Social Sciences');

-- Step 2: Insert Departments data

INSERT INTO Departments (department_name, faculty_id)
VALUES

('Computer Science', 1),
('Information Technology', 1),
('Software Engineering', 1),
('Accounting and Finance', 2),
('Business Administration', 2),
('Economics and Development Studies', 2),
('Mechanical Engineering', 3),
('Electrical Engineering', 3),
('Civil Engineering', 3),
('Real Estate and Construction Management', 3),
('Nursing', 4),
('Public Health', 4),
('Pharmacy', 4),
('Education', 5),
('Psychology', 5),
('Sociology', 5);


-- Step 3: Insert Programs data

INSERT INTO Programs (program_name, department_id)
VALUES

('BSc Computer Science', 1),
('BSc Information Technology', 2),
('BSc Software Engineering', 3),
('Bachelor of Commerce', 4),
('BBA Human Resource Management', 5),
('BSc Mechanical Engineering', 6),
('BSc Electrical Engineering', 7),
('BSc Nursing', 8),
('BSc Public Health', 9),
('Bachelor of Education Arts', 10),
('BA Psychology', 11),
('BA Sociology', 12),
('BSc Civil Engineering', 13),
('BSc Quantity Surveying', 14),
('BSc Real Estate', 14),
('Bachelor of Economics', 15),
('BA Economics and Statistics', 15),
('Bachelor of Pharmacy', 16);

-- Step 4: Insert AcademicYears data

INSERT INTO AcademicYears (academic_year_name)
VALUES
('2024/2025'),
('2025/2026'),
('2026/2027');

-- Step 5: Insert semester data

INSERT INTO Semesters (semester_name)
VALUES
('Semester 1'),
('Semester 2');


-- Step 6: Insert Lecturers and directly link them to their respective departments

INSERT INTO Lecturers (name, email, hire_date, department_id)
VALUES
-- Department 1 (Computer Science)
('Dr. James Mwangi', 'jmwangi@sis.ac.ke', '2018-01-15', 1),
('Prof. Anne Wanjiru', 'awanjiru@sis.ac.ke', '2015-09-10', 1),

-- Department 2 (Information Technology)
('Peter Kiptoo', 'pkiptoo@sis.ac.ke', '2020-05-22', 2),
('Dr. Grace Njeri', 'gnjeri@sis.ac.ke', '2017-11-01', 2),

-- Department 3 (Software Engineering)
('Samuel Otieno', 'sotieno@sis.ac.ke', '2019-03-18', 3),
('Dr. Mercy Atieno', 'matieno@sis.ac.ke', '2016-07-09', 3),

-- Department 4 (Accounting & Finance / Commerce)
('Joseph Kariuki', 'jkariuki@sis.ac.ke', '2021-01-12', 4),
('Prof. David Kimani', 'dkimani@sis.ac.ke', '2014-08-27', 4),

-- Department 5 (Business Administration)
('Dr. Patrick Owino', 'powino@sis.ac.ke', '2016-02-10', 5),
('Prof. Sarah Njau', 'snjau@sis.ac.ke', '2014-11-20', 5),

-- Department 6 (Mechanical Engineering)
('Dr. Kevin Maina', 'kmaina@sis.ac.ke', '2019-05-03', 6),
('Elizabeth Wambui', 'ewambui@sis.ac.ke', '2021-08-15', 6),

-- Department 7 (Electrical Engineering)
('Dr. Francis Mutua', 'fmutua@sis.ac.ke', '2017-03-30', 7),
('Prof. Hellen Omolo', 'homolo@sis.ac.ke', '2013-06-25', 7),

-- Department 8 (Nursing)
('George Kamau', 'gkamau@sis.ac.ke', '2020-01-12', 8),
('Dr. Irene Kibet', 'ikibet@sis.ac.ke', '2018-09-14', 8),

-- Department 9 (Public Health)
('Dr. Moses Chege', 'mchege@sis.ac.ke', '2015-12-01', 9),
('Catherine Odhiambo', 'codhiambo@sis.ac.ke', '2022-02-28', 9),

-- Department 10 (Education)
('Prof. Anthony Gichuru', 'agichuru@sis.ac.ke', '2012-04-18', 10),
('Dr. Beatrice Wanjiku', 'bwanjiku@sis.ac.ke', '2019-11-07', 10),

-- Department 11 (Psychology)
('Stephen Omondi', 'somondi@sis.ac.ke', '2021-03-22', 11),
('Dr. Lydia Nyambura', 'lnyambura@sis.ac.ke', '2016-07-19', 11),

-- Department 12 (Sociology)
('Prof. Robert Mathenge', 'rmathenge@sis.ac.ke', '2014-05-14', 12),
('Mary Anyango', 'manyango@sis.ac.ke', '2020-10-30', 12),

-- Department 13 (Civil Engineering)
('Dr. Silas Kipkorir', 'skipkorir@sis.ac.ke', '2017-08-08', 13),
('Janet Mwikali', 'jmwikali@sis.ac.ke', '2022-01-05', 13),

-- Department 14 (Real Estate & Construction)
('Dr. Benson Juma', 'bjuma@sis.ac.ke', '2018-12-12', 14),

-- Department 15 (Economics)
('Victor Otieno', 'votieno@sis.ac.ke', '2021-06-11', 15),

-- Department 16 (Pharmacy) - Reassigned from Dept 14 and 15
('Prof. Alice Weru', 'aweru@sis.ac.ke', '2015-01-20', 16),
('Dr. Gladys Cherono', 'gcherono@sis.ac.ke', '2019-04-16', 16);


-- Step 7: Insert academic courses

INSERT INTO Courses
(course_code, course_name, credits, department_id)
VALUES

-- Computer Science (Department 1)
('CSC101','Introduction to Programming',3,1),
('CSC102','Database Systems',3,1),
('CSC201','Data Structures and Algorithms',3,1),
('CSC202','Operating Systems',3,1),
('CSC303','Artificial Intelligence',3,1),

-- Information Technology (Department 2)
('BIT101','Computer Applications',3,2),
('BIT102','Networking Fundamentals',3,2),
('BIT201','Systems Analysis and Design',3,2),
('BIT302','Cyber Security',3,2),

-- Software Engineering (Department 3)
('SEN101','Software Engineering Principles',3,3),
('SEN201','Object Oriented Programming',3,3),
('SEN301','Software Testing and Quality Assurance',3,3),
('SEN302','Mobile Application Development',3,3),

-- Accounting and Finance (Department 4)
('ACC101','Financial Accounting',3,4),
('ACC201','Cost Accounting',3,4),
('FIN301','Corporate Finance',3,4),

-- Business Administration (Department 5)
('BUS101','Principles of Management',3,5),
('BUS201','Human Resource Management',3,5),
('BUS301','Strategic Management',3,5),
('BUS302','Entrepreneurship',3,5),

-- Economics and Development Studies (Department 6)
('ECO101','Microeconomics',3,6),
('ECO102','Macroeconomics',3,6),
('ECO201','Development Economics',3,6),

-- Mechanical Engineering (Department 7)
('MEC101','Engineering Mathematics I',3,7),
('MEC102','Thermodynamics',3,7),
('MEC201','Fluid Mechanics',3,7),

-- Electrical Engineering (Department 8)
('ELE101','Circuit Theory',3,8),
('ELE201','Digital Electronics',3,8),
('ELE301','Power Systems Engineering',3,8),

-- Civil Engineering (Department 9)
('CIV101','Engineering Drawing',3,9),
('CIV201','Structural Analysis',3,9),
('CIV301','Transportation Engineering',3,9),

-- Real Estate & Construction Management (Department 10)
('QSV101','Introduction to Quantity Surveying',3,10),
('REA201','Property Management',3,10),
('CON301','Construction Project Management',3,10),

-- Nursing (Department 11)
('NUR101','Fundamentals of Nursing',3,11),
('NUR201','Medical Surgical Nursing',3,11),
('NUR301','Community Health Nursing',3,11),

-- Public Health (Department 12)
('PH101','Introduction to Public Health',3,12),
('PH201','Epidemiology',3,12),
('PH301','Health Policy and Management',3,12),

-- Education (Department 13)
('EDU101','Foundations of Education',3,13),
('EDU201','Curriculum Development',3,13),
('EDU301','Educational Psychology',3,13),

-- Psychology (Department 14)
('PSY101','Introduction to Psychology',3,14),
('PSY201','Counselling Psychology',3,14),
('PSY301','Abnormal Psychology',3,14),

-- Sociology (Department 15)
('SOC101','Introduction to Sociology',3,15),
('SOC201','Social Research Methods',3,15),
('SOC301','Urban Sociology',3,15),

-- Pharmacy (Department 16)
('PHA101','Introduction to Pharmacy',3,16),
('PHA201','Pharmaceutics',3,16),
('PHA301','Pharmacology',3,16);

-- Step 8: Insert CourseOfferings

INSERT INTO CourseOfferings (course_id, lecturer_id, semester, academic_year, section_name, classroom, capacity, schedule_day, start_time, end_time)
SELECT TOP 100
    c.course_id, l.lecturer_id, ABS(CHECKSUM(NEWID())) % 2 + 1,
    CASE ABS(CHECKSUM(NEWID())) % 3 WHEN 0 THEN '2024/2025' WHEN 1 THEN '2025/2026' ELSE '2026/2027' END,
    CONCAT('SEC-', ABS(CHECKSUM(NEWID())) % 5 + 1),
    CONCAT(CHAR(65 + ABS(CHECKSUM(NEWID())) % 5), '-', ABS(CHECKSUM(NEWID())) % 400 + 100),
    (ABS(CHECKSUM(NEWID())) % 40) + 30,
    CASE ABS(CHECKSUM(NEWID())) % 5 WHEN 0 THEN 'Monday' WHEN 1 THEN 'Tuesday' WHEN 2 THEN 'Wednesday' WHEN 3 THEN 'Thursday' ELSE 'Friday' END,
    t.start_time, t.end_time
FROM Courses c
INNER JOIN Lecturers l ON c.department_id = l.department_id
CROSS APPLY (
    SELECT 
        CASE ABS(CHECKSUM(NEWID())) % 4 WHEN 0 THEN CAST('08:00:00' AS TIME) WHEN 1 THEN CAST('10:00:00' AS TIME) WHEN 2 THEN CAST('13:00:00' AS TIME) ELSE CAST('15:00:00' AS TIME) END AS start_time,
        CASE ABS(CHECKSUM(NEWID())) % 4 WHEN 0 THEN CAST('10:00:00' AS TIME) WHEN 1 THEN CAST('12:00:00' AS TIME) WHEN 2 THEN CAST('15:00:00' AS TIME) ELSE CAST('17:00:00' AS TIME) END AS end_time
) t
ORDER BY NEWID();



COMMIT TRANSACTION;

END TRY

BEGIN CATCH

    ROLLBACK TRANSACTION;

    PRINT 'Error occurred while creating tables.';
    PRINT ERROR_MESSAGE();

END CATCH;
GO

