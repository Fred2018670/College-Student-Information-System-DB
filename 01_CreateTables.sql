
USE CollegeStudentInformationSystemDB;
GO

BEGIN TRY

    BEGIN TRANSACTION;

CREATE TABLE Faculties (
    faculty_id INT IDENTITY(1,1) PRIMARY KEY,
    faculty_name VARCHAR(100) NOT NULL
);

CREATE TABLE Departments (
    department_id INT IDENTITY(1,1) PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    faculty_id INT NOT NULL,

    FOREIGN KEY (faculty_id)
    REFERENCES Faculties(faculty_id)
);

CREATE TABLE Programs (
    program_id INT IDENTITY(1,1) PRIMARY KEY,
    program_name VARCHAR(100) NOT NULL,
    department_id INT NOT NULL,

    FOREIGN KEY (department_id)
    REFERENCES Departments(department_id)
);

CREATE TABLE Lecturers (
    lecturer_id INT NOT NULL IDENTITY(1,1) PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255),
    hire_date DATE DEFAULT CAST(GETDATE() AS DATE),
    department_id INT,
    
    -- Foreign Key Constraint to link lecturers to departments
    CONSTRAINT FK_Lecturers_Departments 
        FOREIGN KEY (department_id) 
        REFERENCES Departments(department_id)
);

CREATE TABLE Semesters
(
    semester_id INT IDENTITY(1,1) PRIMARY KEY,
    semester_name VARCHAR(20) NOT NULL
);

CREATE TABLE AcademicYears
(
    academic_year_id INT IDENTITY(1,1) PRIMARY KEY,
    academic_year_name VARCHAR(20) NOT NULL
);

CREATE TABLE Students (
    student_id INT IDENTITY(1,1) PRIMARY KEY,
    registration_number VARCHAR(30) NOT NULL UNIQUE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    phone_number VARCHAR(20),
    date_of_birth DATE,
    gender VARCHAR(20),
    address VARCHAR(255),
    emergency_contact VARCHAR(20),
    enrollment_date DATE NOT NULL DEFAULT CAST(GETDATE() AS DATE),
    status VARCHAR(50) DEFAULT 'Active',
    profile_photo VARCHAR(255),
    program_id INT,

    CONSTRAINT FK_Students_Programs
        FOREIGN KEY (program_id)
        REFERENCES Programs(program_id)
);

CREATE TABLE Courses (
    course_id INT IDENTITY(1,1) PRIMARY KEY,
    course_code VARCHAR(20) NOT NULL UNIQUE,
    course_name VARCHAR(255) NOT NULL,
    department_id INT,
    credits INT DEFAULT 3,

    CONSTRAINT FK_Courses_Departments
        FOREIGN KEY (department_id)
        REFERENCES Departments(department_id),

);

CREATE TABLE CourseOfferings (
    offering_id INT IDENTITY(1,1) PRIMARY KEY,
    course_id INT NOT NULL,
    lecturer_id INT NOT NULL,
    semester INT NOT NULL,
    academic_year VARCHAR(10) NOT NULL,
    section_name VARCHAR(20),
    classroom VARCHAR(50),
    capacity INT,
    schedule_day VARCHAR(20),
    start_time TIME,
    end_time TIME,

    CONSTRAINT FK_CourseOfferings_Courses
        FOREIGN KEY (course_id)
        REFERENCES Courses(course_id),

    CONSTRAINT FK_CourseOfferings_Lecturers
        FOREIGN KEY (lecturer_id)
        REFERENCES Lecturers(lecturer_id)
);

CREATE TABLE Enrollments (
    enrollment_id INT NOT NULL IDENTITY(1,1) PRIMARY KEY,
    student_id INT NOT NULL,
    offering_id INT NOT NULL,
    enrollment_date DATE DEFAULT CAST(GETDATE() AS DATE),
    semester INT NOT NULL,
    academic_year VARCHAR(10),

    -- Foreign Key Constraints
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (offering_id) REFERENCES CourseOfferings(offering_id),

    -- Composite Unique Constraint ties each enrollment to a Student and CourseOffering
    CONSTRAINT UQ_Student_Offering UNIQUE (student_id, offering_id)
);

CREATE TABLE Attendance (
    attendance_id INT IDENTITY(1,1) PRIMARY KEY,
    student_id INT NOT NULL,
    offering_id INT NOT NULL,
    attendance_date DATE DEFAULT CAST(GETDATE() AS DATE),
    status VARCHAR(20),

    -- Foreign Key Constraints
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (offering_id) REFERENCES CourseOfferings(offering_id),

    -- Composite Unique Constraint prevents students from registering multiple attendance
    CONSTRAINT UQ_Attendance UNIQUE (student_id, offering_id, attendance_date)
);


CREATE TABLE Assessments (
    assessment_id INT IDENTITY(1,1) PRIMARY KEY,
    offering_id INT NOT NULL,
    assessment_name VARCHAR(100) NOT NULL,
    assessment_type VARCHAR(50),
    max_score DECIMAL(5,2) NOT NULL,
    weight_percentage DECIMAL(5,2),
    assessment_date DATE,

    CONSTRAINT FK_Assessments_CourseOfferings
        FOREIGN KEY (offering_id)
        REFERENCES CourseOfferings(offering_id)
);

CREATE TABLE AssessmentScores (
    score_id INT IDENTITY(1,1) PRIMARY KEY,
    assessment_id INT NOT NULL,
    student_id INT NOT NULL,
    score DECIMAL(5,2) NOT NULL,
    remarks VARCHAR(100),

    CONSTRAINT FK_AssessmentScores_Assessments
        FOREIGN KEY (assessment_id)
        REFERENCES Assessments(assessment_id),

    CONSTRAINT FK_AssessmentScores_Students
        FOREIGN KEY (student_id)
        REFERENCES Students(student_id)
);

CREATE TABLE StudentGrades (
    grade_id INT NOT NULL IDENTITY(1,1) PRIMARY KEY,
    student_id INT NOT NULL,
    offering_id INT NOT NULL,
    grade CHAR(2) NOT NULL,
    grade_points DECIMAL(3,2),
    status VARCHAR(20),
    attempt_number INT DEFAULT 1,

    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (offering_id) REFERENCES CourseOfferings(offering_id)
);

    COMMIT TRANSACTION;

END TRY

BEGIN CATCH

    ROLLBACK TRANSACTION;

    PRINT 'Error occurred while creating tables.';
    PRINT ERROR_MESSAGE();

END CATCH;
GO







