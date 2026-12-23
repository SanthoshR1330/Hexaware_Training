
-- =========================================
-- STEP 1: CREATE DATABASE
-- =========================================

CREATE DATABASE TMS_Training_DB;
GO

USE TMS_Training_DB;
GO

-- =========================================
-- STEP 2: CREATE TABLES
-- =========================================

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

-- =========================================
-- STEP 3: INSERT LEARNER VALUES
-- =========================================

INSERT INTO Learner VALUES
(101, 'Arun', 'arun@gmail.com', 'Karur'),
(102, 'Gopi', 'gopi@gmail.com', 'Trichy'),
(103, 'Priya', 'priya@gmail.com', 'Salem'),
(104, 'Rahul', 'rahul@gmail.com', 'Erode'),
(105, 'Anand', 'anand@gmail.com', 'Karur'),
(106, 'Divya', 'divya@gmail.com', 'Chennai'),
(107, 'Kumar', 'kumar@gmail.com', 'Madurai'),
(108, 'Sneha', 'sneha@gmail.com', 'Coimbatore');

-- =========================================
-- STEP 4: INSERT COURSE VALUES
-- =========================================

INSERT INTO Course VALUES
(1, 'Python'),
(2, 'SQL'),
(3, 'Java'),
(4, 'MongoDB'),
(5, 'Data Science');

-- =========================================
-- STEP 5: INSERT TRAINER VALUES
-- =========================================

INSERT INTO Trainer VALUES
(201, 'Ravi'),
(202, 'Karthik'),
(203, 'Priya'),
(204, 'Suresh');

-- =========================================
-- STEP 6: INSERT BATCH VALUES
-- =========================================

INSERT INTO Batch VALUES
(301, 'Python Batch A', 1, 201),
(302, 'SQL Batch A', 2, 202),
(303, 'Java Batch A', 3, 203),
(304, 'MongoDB Batch A', 4, 204),
(305, 'Python Batch B', 1, 201);

-- =========================================
-- STEP 7: INSERT ENROLLMENT VALUES
-- =========================================

INSERT INTO Enrollment VALUES
(501, 101, 301, '2026-01-05'),
(502, 102, 301, '2026-01-06'),
(503, 103, 302, '2026-01-07'),
(504, 104, 302, '2026-01-08'),
(505, 105, 303, '2026-02-05'),
(506, 106, 304, '2026-02-06'),
(507, 107, 305, '2026-02-07');

-- =========================================
-- STEP 8: INSERT ATTENDANCE VALUES
-- =========================================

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

-- =========================================
-- QUESTION 1:
-- LEARNER NAMES WITH BATCH NAMES
-- INNER JOIN
-- =========================================

SELECT
    L.Learner_Name,
    B.Batch_Name
FROM Learner L
INNER JOIN Enrollment E
ON L.Learner_ID = E.Learner_ID
INNER JOIN Batch B
ON E.Batch_ID = B.Batch_ID;

-- =========================================
-- QUESTION 2:
-- BATCH NAME, COURSE NAME AND TRAINER NAME
-- MULTIPLE JOIN
-- =========================================

SELECT
    B.Batch_Name,
    C.Course_Name,
    T.Trainer_Name
FROM Batch B
INNER JOIN Course C
ON B.Course_ID = C.Course_ID
INNER JOIN Trainer T
ON B.Trainer_ID = T.Trainer_ID;

-- =========================================
-- QUESTION 3:
-- LEARNERS WHO HAVE NOT ENROLLED
-- LEFT JOIN + IS NULL
-- =========================================

SELECT
    L.Learner_ID,
    L.Learner_Name,
    E.Enrollment_ID
FROM Learner L
LEFT JOIN Enrollment E
ON L.Learner_ID = E.Learner_ID
WHERE E.Enrollment_ID IS NULL;

-- =========================================
-- QUESTION 4:
-- ALL COURSES INCLUDING COURSES WITHOUT BATCHES
-- LEFT JOIN
-- =========================================

SELECT
    C.Course_ID,
    C.Course_Name,
    B.Batch_Name
FROM Course C
LEFT JOIN Batch B
ON C.Course_ID = B.Course_ID;

-- =========================================
-- QUESTION 5:
-- ALL BATCHES WITH LEARNER NAMES
-- LEFT JOIN
-- =========================================

SELECT
    B.Batch_Name,
    L.Learner_Name
FROM Batch B
LEFT JOIN Enrollment E
ON B.Batch_ID = E.Batch_ID
LEFT JOIN Learner L
ON E.Learner_ID = L.Learner_ID;

-- =========================================
-- QUESTION 6:
-- TOTAL NUMBER OF LEARNERS IN EACH BATCH
-- JOIN + GROUP BY + COUNT
-- =========================================

SELECT
    B.Batch_Name,
    COUNT(DISTINCT E.Learner_ID) AS Total_Learners
FROM Batch B
LEFT JOIN Enrollment E
ON B.Batch_ID = E.Batch_ID
GROUP BY B.Batch_ID, B.Batch_Name;

-- =========================================
-- QUESTION 7:
-- DISPLAY LEARNERS WHO WERE ABSENT
-- JOIN + WHERE
-- =========================================

SELECT
    L.Learner_Name,
    A.Attendance_Date,
    A.Status
FROM Learner L
INNER JOIN Enrollment E
ON L.Learner_ID = E.Learner_ID
INNER JOIN Attendance A
ON E.Enrollment_ID = A.Enrollment_ID
WHERE A.Status = 'Absent';

-- =========================================
-- STEP 9: VERIFY ALL TABLES
-- =========================================

SELECT * FROM Learner;
SELECT * FROM Course;
SELECT * FROM Trainer;
SELECT * FROM Batch;
SELECT * FROM Enrollment;
SELECT * FROM Attendance;
