
-- =====================================================
-- TRAINING MANAGEMENT SYSTEM (TMS)
-- COMPLETE SQL SERVER PRACTICE
-- =====================================================

-- 1. CREATE DATABASE

CREATE DATABASE TMS_Practice1;
GO

USE TMS_Practice1;
GO

-- =====================================================
-- 2. CREATE TABLES
-- =====================================================

CREATE TABLE Learner (
    Learner_ID INT PRIMARY KEY,
    Learner_Name VARCHAR(50) NOT NULL,
    Email VARCHAR(100),
    Age INT,
    City VARCHAR(50)
);

CREATE TABLE Course (
    Course_ID INT PRIMARY KEY,
    Course_Name VARCHAR(100) NOT NULL,
    Duration INT,
    Fee DECIMAL(10,2)
);

CREATE TABLE Trainer (
    Trainer_ID INT PRIMARY KEY,
    Trainer_Name VARCHAR(50) NOT NULL,
    Email VARCHAR(100)
);

CREATE TABLE Batch (
    Batch_ID INT PRIMARY KEY,
    Batch_Name VARCHAR(100),
    Course_ID INT,
    Trainer_ID INT,
    FOREIGN KEY (Course_ID) REFERENCES Course(Course_ID),
    FOREIGN KEY (Trainer_ID) REFERENCES Trainer(Trainer_ID)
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

CREATE TABLE Attendance (
    Attendance_ID INT PRIMARY KEY,
    Enrollment_ID INT,
    Attendance_Date DATE,
    Status VARCHAR(20),
    FOREIGN KEY (Enrollment_ID) REFERENCES Enrollment(Enrollment_ID)
);

CREATE TABLE Assessment_Score (
    Assessment_ID INT PRIMARY KEY,
    Enrollment_ID INT,
    Score INT,
    FOREIGN KEY (Enrollment_ID) REFERENCES Enrollment(Enrollment_ID)
);

-- =====================================================
-- 3. INSERT VALUES
-- =====================================================

-- LEARNER

INSERT INTO Learner VALUES
(101, 'Arun', 'arun@gmail.com', 21, 'Chennai'),
(102, 'Bala', 'bala@gmail.com', 22, 'Coimbatore'),
(103, 'Charan', 'charan@gmail.com', 20, 'Bangalore'),
(104, 'Deepa', 'deepa@gmail.com', 23, 'Chennai'),
(105, 'Eswar', 'eswar@gmail.com', 21, 'Madurai'),
(106, 'Farah', 'farah@gmail.com', 22, 'Salem'),
(107, 'Gokul', 'gokul@gmail.com', 20, 'Trichy');

-- COURSE

INSERT INTO Course VALUES
(1, 'Python Foundation', 30, 15000),
(2, 'Java Programming', 45, 20000),
(3, 'SQL Server', 30, 12000),
(4, 'Web Development', 40, 25000),
(5, 'Data Science', 60, 30000),
(6, 'C Programming', 30, 18000);

-- TRAINER

INSERT INTO Trainer VALUES
(1, 'Rajesh', 'rajesh@gmail.com'),
(2, 'Priya', 'priya@gmail.com'),
(3, 'Karthik', 'karthik@gmail.com'),
(4, 'Divya', 'divya@gmail.com');

-- BATCH

INSERT INTO Batch VALUES
(101, 'Python Morning', 1, 1),
(102, 'Java Evening', 2, 2),
(103, 'SQL Morning', 3, 1),
(104, 'Python Full Stack', 1, 1),
(105, 'Web Development', 4, 3),
(106, 'Data Science', 5, 4),
(107, 'Java Weekend', 2, 2);

-- ENROLLMENT

INSERT INTO Enrollment VALUES
(201, 101, 1, 101, '2026-12-01'),
(202, 102, 2, 102, '2026-12-02'),
(203, 103, 1, 104, '2026-12-03'),
(204, 104, 3, 103, '2026-12-04'),
(205, 105, 4, 105, '2026-12-05'),
(206, 101, 2, 102, '2026-12-06'),
(207, 102, 5, 106, '2026-12-07');

-- ATTENDANCE

INSERT INTO Attendance VALUES
(301, 201, '2026-12-08', 'Present'),
(302, 202, '2026-12-08', 'Absent'),
(303, 203, '2026-12-08', 'Present'),
(304, 204, '2026-12-09', 'Present'),
(305, 205, '2026-12-09', 'Absent'),
(306, 206, '2026-12-09', 'Present'),
(307, 207, '2026-12-10', 'Present');

-- ASSESSMENT SCORE

INSERT INTO Assessment_Score VALUES
(401, 201, 85),
(402, 202, 90),
(403, 203, 75),
(404, 204, 95),
(405, 205, 65),
(406, 206, 90),
(407, 207, 92);

-- =====================================================
-- 4. DISPLAY ALL TABLES
-- =====================================================

SELECT * FROM Learner;
SELECT * FROM Course;
SELECT * FROM Trainer;
SELECT * FROM Batch;
SELECT * FROM Enrollment;
SELECT * FROM Attendance;
SELECT * FROM Assessment_Score;

-- =====================================================
-- 5. IN, NOT IN, EXISTS, NOT EXISTS
-- =====================================================

-- Learners who are not enrolled

SELECT *
FROM Learner
WHERE Learner_ID NOT IN (
    SELECT Learner_ID FROM Enrollment
);

-- Learners who are enrolled using EXISTS

SELECT *
FROM Learner L
WHERE EXISTS (
    SELECT 1
    FROM Enrollment E
    WHERE E.Learner_ID = L.Learner_ID
);

-- Learners who are enrolled using IN

SELECT Learner_ID, Learner_Name
FROM Learner
WHERE Learner_ID IN (
    SELECT Learner_ID FROM Enrollment
);

-- Learners who are not enrolled using NOT EXISTS

SELECT L.Learner_ID, L.Learner_Name
FROM Learner L
WHERE NOT EXISTS (
    SELECT 1
    FROM Enrollment E
    WHERE E.Learner_ID = L.Learner_ID
);

-- Find learners enrolled in Python or Java courses

SELECT DISTINCT L.Learner_ID, L.Learner_Name
FROM Learner L
WHERE L.Learner_ID IN (
    SELECT E.Learner_ID
    FROM Enrollment E
    WHERE E.Course_ID IN (
        SELECT Course_ID
        FROM Course
        WHERE Course_Name IN ('Python Foundation', 'Java Programming')
    )
);

-- Courses that have no enrollments

SELECT Course_ID, Course_Name
FROM Course
WHERE Course_ID NOT IN (
    SELECT Course_ID FROM Enrollment
);

-- =====================================================
-- 6. INNER JOIN
-- =====================================================

-- Display learner names and enrollment IDs

SELECT L.Learner_ID, L.Learner_Name,
       E.Enrollment_ID, E.Enrollment_Date
FROM Learner L
INNER JOIN Enrollment E
ON L.Learner_ID = E.Learner_ID;

-- Display each enrollment with course name and fee

SELECT E.Enrollment_ID, E.Learner_ID,
       C.Course_Name, C.Fee
FROM Enrollment E
INNER JOIN Course C
ON E.Course_ID = C.Course_ID;

-- Which trainer is assigned to each batch?

SELECT B.Batch_ID, B.Batch_Name,
       T.Trainer_Name
FROM Batch B
INNER JOIN Trainer T
ON B.Trainer_ID = T.Trainer_ID;

-- Display enrollment IDs and attendance dates and status

SELECT E.Enrollment_ID, E.Learner_ID,
       A.Attendance_Date, A.Status
FROM Enrollment E
INNER JOIN Attendance A
ON E.Enrollment_ID = A.Enrollment_ID;

-- Display learner name, course name and enrollment date

SELECT L.Learner_Name, C.Course_Name,
       E.Enrollment_Date
FROM Learner L
INNER JOIN Enrollment E
ON L.Learner_ID = E.Learner_ID
INNER JOIN Course C
ON E.Course_ID = C.Course_ID;

-- =====================================================
-- 7. SELF JOIN
-- =====================================================

-- Find batches for same course

SELECT
    B1.Batch_Name AS First_Batch,
    B2.Batch_Name AS Second_Batch,
    B1.Course_ID
FROM Batch B1
INNER JOIN Batch B2
ON B1.Course_ID = B2.Course_ID
WHERE B1.Batch_ID < B2.Batch_ID;

-- Batches assigned to same trainer

SELECT
    B1.Batch_Name AS Batch_1,
    B2.Batch_Name AS Batch_2,
    B1.Trainer_ID
FROM Batch B1
INNER JOIN Batch B2
ON B1.Trainer_ID = B2.Trainer_ID
WHERE B1.Batch_ID < B2.Batch_ID;

-- =====================================================
-- 8. AGGREGATE FUNCTIONS AND SUBQUERIES
-- =====================================================

-- Courses with fees greater than average fee

SELECT Course_Name, Fee
FROM Course
WHERE Fee > (
    SELECT AVG(Fee) FROM Course
);

-- Course with maximum fee

SELECT Course_Name, Fee
FROM Course
WHERE Fee = (
    SELECT MAX(Fee) FROM Course
);

-- Find courses with fees greater than Python Foundation

SELECT Course_Name, Fee
FROM Course
WHERE Fee > (
    SELECT Fee
    FROM Course
    WHERE Course_Name = 'Python Foundation'
);

-- Find courses with fees greater than ANY other course
-- excluding Python Foundation

SELECT Course_Name, Fee
FROM Course
WHERE Fee > ANY (
    SELECT Fee
    FROM Course
    WHERE Course_Name <> 'Python Foundation'
);

-- Find courses with fees greater than ALL other courses
-- excluding Python Foundation

SELECT Course_Name, Fee
FROM Course
WHERE Fee > ALL (
    SELECT Fee
    FROM Course
    WHERE Course_Name <> 'Python Foundation'
);

-- Learners enrolled in the most expensive course

SELECT Learner_ID, Learner_Name
FROM Learner
WHERE Learner_ID IN (
    SELECT Learner_ID
    FROM Enrollment
    WHERE Course_ID IN (
        SELECT Course_ID
        FROM Course
        WHERE Fee = (
            SELECT MAX(Fee) FROM Course
        )
    )
);

-- =====================================================
-- 9. CORRELATED AND NON-CORRELATED SUBQUERIES
-- =====================================================

-- Non-correlated subquery

SELECT Course_Name, Fee
FROM Course
WHERE Fee > (
    SELECT AVG(Fee) FROM Course
);

-- Correlated subquery

SELECT L.Learner_ID, L.Learner_Name
FROM Learner L
WHERE EXISTS (
    SELECT 1
    FROM Enrollment E
    WHERE E.Learner_ID = L.Learner_ID
);

-- Find trainers handling more batches than average trainer

SELECT
    T.Trainer_ID,
    T.Trainer_Name,
    COUNT(B.Batch_ID) AS Total_Batches
FROM Trainer T
LEFT JOIN Batch B
ON T.Trainer_ID = B.Trainer_ID
GROUP BY T.Trainer_ID, T.Trainer_Name
HAVING COUNT(B.Batch_ID) > (
    SELECT AVG(CAST(TotalCount AS DECIMAL(10,2)))
    FROM (
        SELECT COUNT(B2.Batch_ID) AS TotalCount
        FROM Trainer T2
        LEFT JOIN Batch B2
        ON T2.Trainer_ID = B2.Trainer_ID
        GROUP BY T2.Trainer_ID
    ) AS TrainerCounts
);

-- =====================================================
-- 10. GROUP BY AND HAVING
-- =====================================================

-- Courses having more enrollments than average enrollments

SELECT
    C.Course_ID,
    C.Course_Name,
    COUNT(E.Enrollment_ID) AS Total_Enrollments
FROM Course C
LEFT JOIN Enrollment E
ON C.Course_ID = E.Course_ID
GROUP BY C.Course_ID, C.Course_Name
HAVING COUNT(E.Enrollment_ID) > (
    SELECT AVG(CAST(TotalCount AS DECIMAL(10,2)))
    FROM (
        SELECT COUNT(E2.Enrollment_ID) AS TotalCount
        FROM Course C2
        LEFT JOIN Enrollment E2
        ON C2.Course_ID = E2.Course_ID
        GROUP BY C2.Course_ID
    ) AS CourseCounts
);

-- =====================================================
-- 11. CTE - COMMON TABLE EXPRESSION
-- =====================================================

-- CTE Syntax

-- WITH CTE_Name AS (
--     SELECT columns FROM Table_Name
-- )
-- SELECT * FROM CTE_Name;

-- Course-wise enrollment report

;WITH CourseWiseEnrollment AS (
    SELECT
        C.Course_ID,
        C.Course_Name,
        COUNT(E.Enrollment_ID) AS Total_Enrollments
    FROM Course C
    LEFT JOIN Enrollment E
    ON C.Course_ID = E.Course_ID
    GROUP BY C.Course_ID, C.Course_Name
)
SELECT *
FROM CourseWiseEnrollment
ORDER BY Total_Enrollments DESC;

-- Learner assessment report

;WITH LearnerPerformance AS (
    SELECT
        L.Learner_ID,
        L.Learner_Name,
        AVG(CAST(A.Score AS DECIMAL(10,2))) AS Average_Score
    FROM Learner L
    JOIN Enrollment E
    ON L.Learner_ID = E.Learner_ID
    JOIN Assessment_Score A
    ON E.Enrollment_ID = A.Enrollment_ID
    GROUP BY L.Learner_ID, L.Learner_Name
)
SELECT *
FROM LearnerPerformance
ORDER BY Average_Score DESC;

-- =====================================================
-- 12. WINDOW FUNCTIONS
-- =====================================================

-- ROW_NUMBER

SELECT
    L.Learner_Name,
    A.Score,
    ROW_NUMBER() OVER (
        ORDER BY A.Score DESC
    ) AS Row_Number
FROM Learner L
JOIN Enrollment E
ON L.Learner_ID = E.Learner_ID
JOIN Assessment_Score A
ON E.Enrollment_ID = A.Enrollment_ID;

-- RANK

SELECT
    L.Learner_Name,
    A.Score,
    RANK() OVER (
        ORDER BY A.Score DESC
    ) AS Learner_Rank
FROM Learner L
JOIN Enrollment E
ON L.Learner_ID = E.Learner_ID
JOIN Assessment_Score A
ON E.Enrollment_ID = A.Enrollment_ID;

-- DENSE_RANK

SELECT
    L.Learner_Name,
    A.Score,
    DENSE_RANK() OVER (
        ORDER BY A.Score DESC
    ) AS Dense_Rank
FROM Learner L
JOIN Enrollment E
ON L.Learner_ID = E.Learner_ID
JOIN Assessment_Score A
ON E.Enrollment_ID = A.Enrollment_ID;

-- PARTITION BY - Course-wise learner ranking

SELECT
    C.Course_Name,
    L.Learner_Name,
    A.Score,
    DENSE_RANK() OVER (
        PARTITION BY C.Course_ID
        ORDER BY A.Score DESC
    ) AS Course_Rank
FROM Learner L
JOIN Enrollment E
ON L.Learner_ID = E.Learner_ID
JOIN Course C
ON E.Course_ID = C.Course_ID
JOIN Assessment_Score A
ON E.Enrollment_ID = A.Enrollment_ID;

-- Batch performance ranking

;WITH BatchPerformance AS (
    SELECT
        B.Batch_ID,
        B.Batch_Name,
        COUNT(E.Enrollment_ID) AS Total_Learners
    FROM Batch B
    LEFT JOIN Enrollment E
    ON B.Batch_ID = E.Batch_ID
    GROUP BY B.Batch_ID, B.Batch_Name
)
SELECT
    Batch_ID,
    Batch_Name,
    Total_Learners,
    DENSE_RANK() OVER (
        ORDER BY Total_Learners DESC
    ) AS Batch_Rank
FROM BatchPerformance
ORDER BY Batch_Rank;

-- =====================================================
-- 13. ALTER TABLE
-- =====================================================

-- Add Available Seats column

ALTER TABLE Batch
ADD Available_Seats INT NOT NULL
CONSTRAINT DF_Batch_Available DEFAULT 30;

-- Update available seats

UPDATE Batch
SET Available_Seats = 1
WHERE Batch_ID = 101;

-- Display updated batch details

SELECT * FROM Batch;

-- =====================================================
-- 14. FINAL VERIFICATION
-- =====================================================

SELECT * FROM Learner;
SELECT * FROM Course;
SELECT * FROM Trainer;
SELECT * FROM Batch;
SELECT * FROM Enrollment;
SELECT * FROM Attendance;
SELECT * FROM Assessment_Score;

-- =====================================================
-- END OF TMS SQL PRACTICE
-- =====================================================
