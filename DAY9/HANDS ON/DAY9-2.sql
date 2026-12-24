
-- =========================================
-- DAY 9 - CREATE DATABASE
-- =========================================

IF DB_ID('TMS_Day9') IS NULL
    CREATE DATABASE TMS_Day9;
GO

USE TMS_Day9;
GO


-- =========================================
-- 1. CREATE TABLES
-- =========================================

CREATE TABLE Course (
    Course_ID INT PRIMARY KEY,
    Course_Name VARCHAR(100) NOT NULL,
    Duration_Days INT,
    Fee DECIMAL(10,2)
);

CREATE TABLE Trainer (
    Trainer_ID INT PRIMARY KEY,
    Trainer_Name VARCHAR(100) NOT NULL
);

CREATE TABLE Batch (
    Batch_ID INT PRIMARY KEY,
    Batch_Name VARCHAR(100),
    Course_ID INT,
    Trainer_ID INT,
    FOREIGN KEY (Course_ID) REFERENCES Course(Course_ID),
    FOREIGN KEY (Trainer_ID) REFERENCES Trainer(Trainer_ID)
);

CREATE TABLE Learner (
    Learner_ID INT PRIMARY KEY,
    Learner_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100),
    City VARCHAR(50)
);

CREATE TABLE Enrollment (
    Enrollment_ID INT PRIMARY KEY,
    Learner_ID INT,
    Course_ID INT,
    Batch_ID INT,
    Enrollment_Date DATE,
    FOREIGN KEY (Learner_ID) REFERENCES Learner(Learner_ID),
    FOREIGN KEY (Course_ID) REFERENCES Course(Course_ID),
    FOREIGN KEY (Batch_ID) REFERENCES Batch(Batch_ID)
);
GO


-- =========================================
-- 2. INSERT COURSE VALUES
-- =========================================

INSERT INTO Course VALUES
(101, 'Python', 45, 5000),
(102, 'Java', 60, 6000),
(103, 'SQL', 30, 4000),
(104, 'Web Development', 50, 7000);


-- =========================================
-- 3. INSERT TRAINER VALUES
-- =========================================

INSERT INTO Trainer VALUES
(201, 'Arun'),
(202, 'Priya'),
(203, 'Kumar');


-- =========================================
-- 4. INSERT BATCH VALUES
-- =========================================

INSERT INTO Batch VALUES
(301, 'Python Batch A', 101, 201),
(302, 'Java Batch A', 102, 202),
(303, 'SQL Batch A', 103, 203),
(304, 'Python Batch B', 101, 201);


-- =========================================
-- 5. INSERT LEARNER VALUES
-- =========================================

INSERT INTO Learner VALUES
(1, 'Santhosh', 'santhosh@gmail.com', 'Chennai'),
(2, 'Rahul', 'rahul@gmail.com', 'Coimbatore'),
(3, 'Priya', 'priya@gmail.com', 'Chennai'),
(4, 'Karthik', 'karthik@gmail.com', 'Bangalore'),
(5, 'Anitha', 'anitha@gmail.com', 'Madurai');


-- =========================================
-- 6. INSERT ENROLLMENT VALUES
-- =========================================

INSERT INTO Enrollment VALUES
(401, 1, 101, 301, '2026-12-01'),
(402, 2, 102, 302, '2026-12-02'),
(403, 3, 103, 303, '2026-12-03'),
(404, 4, 101, 304, '2026-12-04'),
(405, 5, 102, 302, '2026-12-05');
GO


-- =========================================
-- 7. CREATE VIEW: COURSE DETAILS
-- =========================================

CREATE VIEW vw_course_details
AS
SELECT
    Course_ID,
    Course_Name,
    Duration_Days,
    Fee
FROM Course;
GO


-- =========================================
-- 8. CREATE VIEW: TRAINER BATCHES
-- =========================================

CREATE VIEW vw_trainer_batches
AS
SELECT
    T.Trainer_Name,
    B.Batch_Name
FROM Trainer T
INNER JOIN Batch B
    ON T.Trainer_ID = B.Trainer_ID;
GO


-- =========================================
-- 9. CREATE VIEW: LEARNER ENROLLMENT
-- =========================================

CREATE VIEW vw_learner_enrollment
AS
SELECT
    L.Learner_ID,
    L.Learner_Name,
    C.Course_Name,
    B.Batch_Name
FROM Learner L
INNER JOIN Enrollment E
    ON L.Learner_ID = E.Learner_ID
INNER JOIN Course C
    ON E.Course_ID = C.Course_ID
INNER JOIN Batch B
    ON E.Batch_ID = B.Batch_ID;
GO


-- =========================================
-- 10. ALTER VIEW - ADD NEW COLUMN
-- =========================================

ALTER VIEW vw_learner_enrollment
AS
SELECT
    E.Enrollment_ID,
    L.Learner_ID,
    L.Learner_Name,
    C.Course_Name,
    B.Batch_Name
FROM Learner L
INNER JOIN Enrollment E
    ON L.Learner_ID = E.Learner_ID
INNER JOIN Course C
    ON E.Course_ID = C.Course_ID
INNER JOIN Batch B
    ON E.Batch_ID = B.Batch_ID;
GO


-- =========================================
-- 11. EXECUTE ALL VIEWS
-- =========================================

SELECT * FROM vw_course_details;
GO

SELECT * FROM vw_trainer_batches;
GO

SELECT * FROM vw_learner_enrollment;
GO


-- =========================================
-- 12. VERIFY ALL TABLES
-- =========================================

SELECT * FROM Course;
SELECT * FROM Trainer;
SELECT * FROM Batch;
SELECT * FROM Learner;
SELECT * FROM Enrollment;
GO
