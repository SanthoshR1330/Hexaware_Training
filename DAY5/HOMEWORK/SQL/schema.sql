-- Day 5: TMS_DB schema (SQL Server). Run once, before seed_data.sql
IF DB_ID('TMS_DB') IS NULL CREATE DATABASE TMS_DB;
GO
USE TMS_DB;
GO
CREATE TABLE Learner (
    LearnerID   INT PRIMARY KEY,
    LearnerName VARCHAR(50)  NOT NULL,
    Email       VARCHAR(100) NOT NULL UNIQUE,
    DOB         DATE         NULL,
    IsActive    BIT          NOT NULL DEFAULT 1,
    CreatedAt   DATETIME     NOT NULL DEFAULT GETDATE()
);
CREATE TABLE Course (
    CourseID      INT PRIMARY KEY,
    CourseName    VARCHAR(50)   NOT NULL UNIQUE,
    Fee           DECIMAL(10,2) NOT NULL CHECK (Fee >= 0),
    DurationWeeks INT           NOT NULL CHECK (DurationWeeks > 0)
);
CREATE TABLE Trainer (
    TrainerID   INT PRIMARY KEY,
    TrainerName VARCHAR(50)  NOT NULL,
    Email       VARCHAR(100) NOT NULL UNIQUE
);
CREATE TABLE Batch (
    BatchID   INT PRIMARY KEY,
    BatchName VARCHAR(30) NOT NULL UNIQUE,
    CourseID  INT  NOT NULL REFERENCES Course(CourseID),
    TrainerID INT  NOT NULL REFERENCES Trainer(TrainerID),
    StartDate DATE NOT NULL,
    EndDate   DATE NOT NULL,
    CHECK (EndDate > StartDate)
);
CREATE TABLE Enrollment (
    EnrollmentID   INT PRIMARY KEY,
    LearnerID      INT  NOT NULL REFERENCES Learner(LearnerID),
    BatchID        INT  NOT NULL REFERENCES Batch(BatchID),
    EnrollmentDate DATE NOT NULL DEFAULT CAST(GETDATE() AS DATE),
    Status         VARCHAR(15) NOT NULL DEFAULT 'Active'
                   CHECK (Status IN ('Active','Completed','Dropped')),
    UNIQUE (LearnerID, BatchID)
);
CREATE TABLE Attendance (
    AttendanceID   INT PRIMARY KEY,
    EnrollmentID   INT  NOT NULL REFERENCES Enrollment(EnrollmentID),
    AttendanceDate DATE NOT NULL,
    Status         VARCHAR(10) NOT NULL DEFAULT 'Present'
                   CHECK (Status IN ('Present','Absent')),
    UNIQUE (EnrollmentID, AttendanceDate)
);
CREATE TABLE Assessment_Score (
    ScoreID        INT PRIMARY KEY,
    EnrollmentID   INT          NOT NULL REFERENCES Enrollment(EnrollmentID),
    AssessmentName VARCHAR(50)  NOT NULL,
    Score          DECIMAL(5,2) NOT NULL CHECK (Score BETWEEN 0 AND 100),
    AssessmentDate DATE         NOT NULL,
    UNIQUE (EnrollmentID, AssessmentName)
);
