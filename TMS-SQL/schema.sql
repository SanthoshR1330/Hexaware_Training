/*
 TMS - Fresh SQL Server schema
 WARNING: This script drops and recreates TMS_DB_ONE if it exists.
*/
USE master;
GO

IF DB_ID(N'TMS_DB_ONE') IS NOT NULL
BEGIN
    ALTER DATABASE TMS_DB_ONE SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE TMS_DB_ONE;
END;
GO

CREATE DATABASE TMS_DB_ONE;
GO
USE TMS_DB_ONE;
GO

CREATE TABLE dbo.Learner
(
    Learner_ID INT NOT NULL PRIMARY KEY,
    Learner_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(150) NOT NULL UNIQUE,
    Age INT NOT NULL CHECK (Age >= 18),
    City VARCHAR(80) NOT NULL CONSTRAINT DF_Learner_City DEFAULT ('Bangalore'),
    Created_At DATETIME2 NOT NULL CONSTRAINT DF_Learner_Created DEFAULT (SYSDATETIME())
);
GO

CREATE TABLE dbo.Course
(
    Course_ID INT NOT NULL PRIMARY KEY,
    Course_Name VARCHAR(100) NOT NULL,
    Duration_Days INT NOT NULL CHECK (Duration_Days > 0),
    Fee DECIMAL(10,2) NOT NULL CHECK (Fee > 0)
);
GO

CREATE TABLE dbo.Trainer
(
    Trainer_ID INT NOT NULL PRIMARY KEY,
    Trainer_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(150) NOT NULL UNIQUE
);
GO

CREATE TABLE dbo.Batch
(
    Batch_ID INT NOT NULL PRIMARY KEY,
    Batch_Name VARCHAR(100) NOT NULL,
    Course_ID INT NOT NULL,
    Trainer_ID INT NOT NULL,
    Start_Date DATE NOT NULL,
    End_Date DATE NOT NULL,
    CONSTRAINT CK_Batch_Dates CHECK (End_Date >= Start_Date),
    CONSTRAINT FK_Batch_Course FOREIGN KEY (Course_ID) REFERENCES dbo.Course(Course_ID),
    CONSTRAINT FK_Batch_Trainer FOREIGN KEY (Trainer_ID) REFERENCES dbo.Trainer(Trainer_ID)
);
GO

CREATE TABLE dbo.Enrollment
(
    Enrollment_ID INT NOT NULL PRIMARY KEY,
    Learner_ID INT NOT NULL,
    Batch_ID INT NOT NULL,
    Enrollment_Date DATE NOT NULL CONSTRAINT DF_Enrollment_Date DEFAULT (CONVERT(date, GETDATE())),
    Enrollment_Status VARCHAR(20) NOT NULL CONSTRAINT DF_Enrollment_Status DEFAULT ('Active'),
    CONSTRAINT CK_Enrollment_Status CHECK (Enrollment_Status IN ('Active','Completed','Cancelled')),
    CONSTRAINT FK_Enrollment_Learner FOREIGN KEY (Learner_ID) REFERENCES dbo.Learner(Learner_ID),
    CONSTRAINT FK_Enrollment_Batch FOREIGN KEY (Batch_ID) REFERENCES dbo.Batch(Batch_ID),
    CONSTRAINT UQ_Enrollment_Learner_Batch UNIQUE (Learner_ID, Batch_ID)
);
GO

CREATE TABLE dbo.Attendance
(
    Attendance_ID INT NOT NULL PRIMARY KEY,
    Enrollment_ID INT NOT NULL,
    Attendance_Date DATE NOT NULL,
    Status VARCHAR(10) NOT NULL CHECK (Status IN ('Present','Absent','Late')),
    CONSTRAINT FK_Attendance_Enrollment FOREIGN KEY (Enrollment_ID) REFERENCES dbo.Enrollment(Enrollment_ID),
    CONSTRAINT UQ_Attendance_Enrollment_Date UNIQUE (Enrollment_ID, Attendance_Date)
);
GO

CREATE TABLE dbo.Assessment_Score
(
    Assessment_ID INT NOT NULL PRIMARY KEY,
    Enrollment_ID INT NOT NULL,
    Assessment_Name VARCHAR(100) NOT NULL,
    Score DECIMAL(5,2) NOT NULL CHECK (Score BETWEEN 0 AND 100),
    Assessment_Date DATE NOT NULL,
    CONSTRAINT FK_Assessment_Enrollment FOREIGN KEY (Enrollment_ID) REFERENCES dbo.Enrollment(Enrollment_ID)
);
GO

CREATE INDEX IX_Enrollment_Batch ON dbo.Enrollment(Batch_ID);
CREATE INDEX IX_Attendance_Date_Status ON dbo.Attendance(Attendance_Date, Status);
CREATE INDEX IX_Assessment_Enrollment ON dbo.Assessment_Score(Enrollment_ID);
GO

SELECT DB_NAME() AS CurrentDatabase;
SELECT TABLE_NAME FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_TYPE = 'BASE TABLE' ORDER BY TABLE_NAME;
GO
