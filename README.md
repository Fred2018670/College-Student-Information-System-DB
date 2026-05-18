# College Student Information Management System Database

## Project Overview

This project is a Microsoft SQL Server-based Student Information Management System designed to manage academic operations within a college or university environment.

The database system supports:

* Student management
* Course registration
* Lecturer management
* Academic departments and faculties
* Attendance tracking
* Assessments and grading
* Academic reporting

The project demonstrates relational database design, normalization, SQL querying, views, and stored procedures using Microsoft SQL Server.

---

## Technologies Used

* Microsoft SQL Server
* SQL Server Management Studio (SSMS)
* T-SQL
* Microsoft Excel
* Mockaroo (sample student data generation)

---

## Database Features

* Normalized relational database schema
* Primary and foreign key relationships
* Course enrollment management
* Attendance management
* Assessment and grading system
* Academic performance reporting
* SQL Views
* Stored Procedures

---

## Main Database Tables

* Faculties
* Departments
* Programs
* Students
* Lecturers
* Courses
* CourseOfferings
* Enrollments
* Attendance
* Assessments
* AssessmentScores
* StudentGrades

---

## Project Structure

```text
00_CreateDatabase.sql
01_CreateTables.sql
02A_Insert_Lookup_Data.sql
02B_Import_Students.sql
02C_Insert_Transactional_Data.sql
03_Queries_And_Reports.sql
04_Views.sql
05_Stored_Procedures.sql
```

---

## Execution Order

Run the SQL scripts in the following order:

1. 00_CreateDatabase.sql
2. 01_CreateTables.sql
3. 02A_Insert_Lookup_Data.sql
4. 02B_Import_Students.sql
5. 02C_Insert_Transactional_Data.sql
6. 03_Queries_And_Reports.sql
7. 04_Views.sql
8. 05_Stored_Procedures.sql

---

## Sample Reports Included

* Student Transcript Report
* GPA Calculation
* Lecturer Workload Report
* Attendance Warning Report
* Top Performing Students
* Failed Units Analysis
* Department Performance Dashboard

---

## Student Data Import

Student records were generated using Mockaroo and imported into Microsoft SQL Server using Microsoft Excel.

---

## Future Improvements

* Web-based front-end integration
* Student fee management module
* Authentication and authorization
* Real-time dashboards
* REST API integration

---

## Author

Fred Githae

---

## License

This project is licensed under the MIT License.
