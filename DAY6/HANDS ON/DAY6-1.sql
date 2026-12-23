
CREATE DATABASE TMS_PracticeDB;
GO

USE TMS_PracticeDB;
GO

-- =====================================
-- STEP 1: CREATE TABLES
-- =====================================

CREATE TABLE Learner (
    Learner_ID INT PRIMARY KEY,
    Learner_Name VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    City VARCHAR(50)
);

CREATE TABLE Course (
    Course_ID INT PRIMARY KEY,
    Course_Name VARCHAR(100) NOT NULL
);

CREATE TABLE Trainer (
    Trainer_ID INT PRIMARY KEY,
    Trainer_Name VARCHAR(50) NOT NULL
);

CREATE TABLE Batch (
    Batch_ID INT PRIMARY KEY,
    Batch_Name VARCHAR(50),
    Course_ID INT FOREIGN KEY REFERENCES Course(Course_ID),
    Trainer_ID INT FOREIGN KEY REFERENCES Trainer(Trainer_ID)
);

CREATE TABLE Enrollment (
    Enrollment_ID INT PRIMARY KEY,
    Learner_ID INT FOREIGN KEY REFERENCES Learner(Learner_ID),
    Batch_ID INT FOREIGN KEY REFERENCES Batch(Batch_ID),
    Enrollment_Date DATE
);

CREATE TABLE Attendance (
    Attendance_ID INT PRIMARY KEY,
    Enrollment_ID INT FOREIGN KEY REFERENCES Enrollment(Enrollment_ID),
    Attendance_Date DATE,
    Status VARCHAR(20)
);

-- =====================================
-- STEP 2: INSERT LEARNER RECORDS
-- =====================================

INSERT INTO Learner VALUES
(101, 'Arun', 'arun@gmail.com', 'Karur'),
(102, 'Gopi', 'gopi@gmail.com', 'Trichy'),
(103, 'Priya', 'priya@gmail.com', 'Salem'),
(104, 'Rahul', 'rahul@gmail.com', 'Erode'),
(105, 'Anand', 'anand@gmail.com', 'Karur'),
(106, 'Divya', 'divya@gmail.com', 'Chennai'),
(107, 'Kumar', 'kumar@gmail.com', 'Madurai');

-- =====================================
-- STEP 3: INSERT COURSE RECORDS
-- =====================================

INSERT INTO Course VALUES
(1, 'Python'),
(2, 'SQL'),
(3, 'Java'),
(4, 'MongoDB'),
(5, 'Data Science');

-- =====================================
-- STEP 4: INSERT TRAINER RECORDS
-- =====================================

INSERT INTO Trainer VALUES
(201, 'Ravi'),
(202, 'Kumar'),
(203, 'Priya'),
(204, 'Suresh');

-- =====================================
-- STEP 5: INSERT BATCH RECORDS
-- =====================================

INSERT INTO Batch VALUES
(301, 'Python Batch A', 1, 201),
(302, 'SQL Batch A', 2, 202),
(303, 'Java Batch A', 3, 203),
(304, 'MongoDB Batch A', 4, 204);

-- =====================================
-- STEP 6: INSERT ENROLLMENT RECORDS
-- =====================================

INSERT INTO Enrollment VALUES
(501, 101, 301, '2026-01-05'),
(502, 102, 301, '2026-01-06'),
(503, 103, 302, '2026-01-07'),
(504, 104, 302, '2026-01-08'),
(505, 105, 303, '2026-02-05'),
(506, 106, 304, '2026-02-06');

-- =====================================
-- STEP 7: INSERT ATTENDANCE RECORDS
-- =====================================

INSERT INTO Attendance VALUES
(1, 501, '2026-01-10', 'Present'),
(2, 501, '2026-01-11', 'Absent'),
(3, 502, '2026-01-10', 'Present'),
(4, 502, '2026-01-11', 'Present'),
(5, 503, '2026-01-12', 'Absent'),
(6, 503, '2026-01-13', 'Present'),
(7, 504, '2026-01-12', 'Present'),
(8, 505, '2026-02-10', 'Absent'),
(9, 505, '2026-02-11', 'Present'),
(10, 506, '2026-02-10', 'Present');

-- =====================================
-- QUESTION 1:
-- DISPLAY LEARNER NAMES WITH BATCH NAMES
-- INNER JOIN
-- =====================================

SELECT
    L.Learner_Name,
    B.Batch_Name
FROM Learner L
INNER JOIN Enrollment E
ON L.Learner_ID = E.Learner_ID
INNER JOIN Batch B
ON E.Batch_ID = B.Batch_ID;

-- =====================================
-- QUESTION 2:
-- DISPLAY BATCH, COURSE AND TRAINER NAMES
-- MULTIPLE JOIN
-- =====================================

SELECT
    B.Batch_Name,
    C.Course_Name,
    T.Trainer_Name
FROM Batch B
INNER JOIN Course C
ON B.Course_ID = C.Course_ID
INNER JOIN Trainer T
ON B.Trainer_ID = T.Trainer_ID;

-- =====================================
-- QUESTION 3:
-- DISPLAY ALL LEARNERS INCLUDING
-- LEARNERS WHO HAVE NOT ENROLLED
-- LEFT JOIN
-- =====================================

SELECT
    L.Learner_ID,
    L.Learner_Name,
    E.Enrollment_ID
FROM Learner L
LEFT JOIN Enrollment E
ON L.Learner_ID = E.Learner_ID;

-- =====================================
-- QUESTION 4:
-- DISPLAY ALL COURSES INCLUDING
-- COURSES WITHOUT BATCHES
-- LEFT JOIN
-- =====================================

SELECT
    C.Course_ID,
    C.Course_Name,
    B.Batch_Name
FROM Course C
LEFT JOIN Batch B
ON C.Course_ID = B.Course_ID;

-- =====================================
-- QUESTION 5:
-- DISPLAY ALL BATCHES WITH LEARNER NAMES
-- EVEN IF NO LEARNER IS ENROLLED
-- LEFT JOIN
-- =====================================

SELECT
    B.Batch_Name,
    L.Learner_Name
FROM Batch B
LEFT JOIN Enrollment E
ON B.Batch_ID = E.Batch_ID
LEFT JOIN Learner L
ON E.Learner_ID = L.Learner_ID;

-- =====================================
-- QUESTION 6:
-- TOTAL NUMBER OF LEARNERS IN EACH BATCH
-- JOIN + GROUP BY + COUNT
-- =====================================

SELECT
    B.Batch_Name,
    COUNT(E.Learner_ID) AS Total_Learners
FROM Batch B
LEFT JOIN Enrollment E
ON B.Batch_ID = E.Batch_ID
GROUP BY B.Batch_ID, B.Batch_Name;

-- =====================================
-- QUESTION 7:
-- DISPLAY LEARNERS WHO WERE ABSENT
-- JOIN + WHERE
-- =====================================

SELECT
    L.Learner_Name,
    B.Batch_Name,
    A.Attendance_Date,
    A.Status
FROM Learner L
INNER JOIN Enrollment E
ON L.Learner_ID = E.Learner_ID
INNER JOIN Batch B
ON E.Batch_ID = B.Batch_ID
INNER JOIN Attendance A
ON E.Enrollment_ID = A.Enrollment_ID
WHERE A.Status = 'Absent';

-- =====================================
-- STEP 8: DISPLAY ALL TABLE RECORDS
-- =====================================

SELECT * FROM Learner;
SELECT * FROM Course;
SELECT * FROM Trainer;
SELECT * FROM Batch;
SELECT * FROM Enrollment;
SELECT * FROM Attendance;
