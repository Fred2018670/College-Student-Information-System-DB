
USE master;
GO

IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'CollegeStudentInformationSystemDB')
BEGIN
    EXEC('CREATE DATABASE CollegeStudentInformationSystemDB');
END
GO

