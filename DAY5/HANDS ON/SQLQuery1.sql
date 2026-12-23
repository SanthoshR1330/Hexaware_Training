-- =====================================
-- 1. CREATE DATABASE
-- =====================================

CREATE DATABASE TMS_Data;
GO

USE TMS_Data;
GO


-- =====================================
-- 2. CREATE LEARNER TABLE
-- =====================================

CREATE TABLE Learner (
    Learner_ID INT PRIMARY KEY,
    Learner_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Age INT CHECK (Age >= 18),
    City VARCHAR(100) DEFAULT 'Bangalore'
);


-- =====================================
-- 3. CREATE COURSE TABLE
-- =====================================

CREATE TABLE Course (
    Course_ID INT PRIMARY KEY,
    Course_Name VARCHAR(100),
    Duration INT,
    Fees INT
);


-- =====================================
-- 4. CREATE TRAINER TABLE
-- =====================================

CREATE TABLE Trainer (
    Trainer_ID INT PRIMARY KEY,
    Trainer_Name VARCHAR(100),
    Email VARCHAR(100)
);


-- =====================================
-- 5. CREATE BATCH TABLE
-- =====================================

CREATE TABLE Batch (
    Batch_ID INT PRIMARY KEY,
    Batch_Name VARCHAR(100),
    Course_ID INT,
    Trainer_ID INT,
    FOREIGN KEY (Course_ID) REFERENCES Course(Course_ID),
    FOREIGN KEY (Trainer_ID) REFERENCES Trainer(Trainer_ID)
);


-- =====================================
-- 6. CREATE ENROLLMENT TABLE
-- =====================================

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


-- =====================================
-- 7. CREATE ATTENDANCE TABLE
-- =====================================

CREATE TABLE Attendance (
    Attendance_ID INT PRIMARY KEY,
    Enrollment_ID INT,
    Attendance_Date DATE,
    FOREIGN KEY (Enrollment_ID) REFERENCES Enrollment(Enrollment_ID)
);


-- =====================================
-- 8. CREATE ASSESSMENT_SCORE TABLE
-- =====================================

CREATE TABLE Assessment_Score (
    Score_ID INT PRIMARY KEY,
    Enrollment_ID INT,
    Assessment_Name VARCHAR(100),
    Score DECIMAL(5,2),
    FOREIGN KEY (Enrollment_ID) REFERENCES Enrollment(Enrollment_ID)
);


-- =====================================
-- 9. INSERT LEARNER VALUES
-- =====================================

INSERT INTO Learner
(Learner_ID, Learner_Name, Email, Age, City)
VALUES
(101, 'Arun', 'arun@gmail.com', 21, 'Coimbatore'),
(102, 'Priya', 'priya@gmail.com', 22, 'Chennai'),
(103, 'Gopi', 'gopi@gmail.com', 24, 'Mumbai'),
(104, 'Krish', 'krish@gmail.com', 25, 'Kolkata'),
(105, 'Santosh', 'santosh@gmail.com', 21, 'Delhi');


-- =====================================
-- 10. INSERT COURSE VALUES
-- =====================================

INSERT INTO Course
(Course_ID, Course_Name, Duration, Fees)
VALUES
(201, 'Python Programming', 45, 15000),
(202, 'Java Programming', 60, 20000),
(203, 'Data Science', 90, 30000),
(204, 'Web Development', 60, 18000),
(205, 'SQL Database', 30, 10000);


-- =====================================
-- 11. INSERT TRAINER VALUES
-- =====================================

INSERT INTO Trainer
(Trainer_ID, Trainer_Name, Email)
VALUES
(301, 'Ramesh', 'ramesh@gmail.com'),
(302, 'Kavitha', 'kavitha@gmail.com'),
(303, 'Suresh', 'suresh@gmail.com'),
(304, 'Divya', 'divya@gmail.com'),
(305, 'Manoj', 'manoj@gmail.com');


-- =====================================
-- 12. INSERT BATCH VALUES
-- =====================================

INSERT INTO Batch
(Batch_ID, Batch_Name, Course_ID, Trainer_ID)
VALUES
(401, 'Python Batch A', 201, 301),
(402, 'Java Batch A', 202, 302),
(403, 'Data Science Batch A', 203, 303),
(404, 'Web Batch A', 204, 304),
(405, 'SQL Batch A', 205, 305);


-- =====================================
-- 13. INSERT ENROLLMENT VALUES
-- =====================================

INSERT INTO Enrollment
(Enrollment_ID, Learner_ID, Course_ID, Batch_ID, Enrollment_Date)
VALUES
(501, 101, 201, 401, '2026-12-01'),
(502, 102, 202, 402, '2026-12-02'),
(503, 103, 203, 403, '2026-12-03'),
(504, 104, 204, 404, '2026-12-04'),
(505, 105, 205, 405, '2026-12-05');


-- =====================================
-- 14. INSERT ATTENDANCE VALUES
-- =====================================

INSERT INTO Attendance
(Attendance_ID, Enrollment_ID, Attendance_Date)
VALUES
(601, 501, '2026-12-02'),
(602, 502, '2026-12-02'),
(603, 503, '2026-12-03'),
(604, 504, '2026-12-04'),
(605, 505, '2026-12-05');


-- =====================================
-- 15. INSERT ASSESSMENT SCORE VALUES
-- =====================================

INSERT INTO Assessment_Score
(Score_ID, Enrollment_ID, Assessment_Name, Score)
VALUES
(701, 501, 'Python Test', 85.50),
(702, 502, 'Java Test', 90.00),
(703, 503, 'Data Science Test', 88.50),
(704, 504, 'HTML CSS Test', 78.00),
(705, 505, 'SQL Test', 95.00);


-- =====================================
-- 16. SELECT ALL TABLES
-- =====================================

SELECT * FROM Learner;
SELECT * FROM Course;
SELECT * FROM Trainer;
SELECT * FROM Batch;
SELECT * FROM Enrollment;
SELECT * FROM Attendance;
SELECT * FROM Assessment_Score;


-- =====================================
-- 17. WHERE CONDITIONS
-- =====================================

SELECT * FROM Learner
WHERE City = 'Kolkata';

SELECT * FROM Learner
WHERE Age > 23;


-- =====================================
-- 18. UPDATE RECORD
-- =====================================

UPDATE Learner
SET Age = 20
WHERE Learner_ID = 105;

SELECT * FROM Learner;


-- =====================================
-- 19. DELETE RECORD
-- =====================================

DELETE FROM Learner
WHERE Learner_ID = 104;

SELECT * FROM Learner;
