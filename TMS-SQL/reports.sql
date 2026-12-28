USE TMS_DB_ONE;
GO

-- Basic SELECT
SELECT * FROM dbo.Learner;
SELECT * FROM dbo.Course;
SELECT * FROM dbo.Trainer;
SELECT * FROM dbo.Batch;
SELECT * FROM dbo.Enrollment;
SELECT * FROM dbo.Attendance;
SELECT * FROM dbo.Assessment_Score;

-- WHERE, comparison, BETWEEN, IN, LIKE
SELECT * FROM dbo.Learner WHERE City = 'Coimbatore';
SELECT * FROM dbo.Learner WHERE Age BETWEEN 20 AND 22;
SELECT * FROM dbo.Course WHERE Course_Name IN ('SQL Server','MongoDB');
SELECT * FROM dbo.Learner WHERE Learner_Name LIKE 'A%';

-- ORDER BY and DISTINCT
SELECT DISTINCT City FROM dbo.Learner ORDER BY City;
SELECT * FROM dbo.Course ORDER BY Fee DESC;

-- UPDATE and DELETE demonstrations (safe update; delete only an unreferenced learner)
UPDATE dbo.Course SET Fee = 7800.00 WHERE Course_ID = 202;
SELECT * FROM dbo.Course WHERE Course_ID = 202;

-- Learner 107 has no enrollment in this seed data.
DELETE FROM dbo.Learner
WHERE Learner_ID = 107
AND NOT EXISTS (SELECT 1 FROM dbo.Enrollment e WHERE e.Learner_ID = Learner.Learner_ID);
-- Reinsert learner 107 so later report examples remain consistent.
IF NOT EXISTS (SELECT 1 FROM dbo.Learner WHERE Learner_ID = 107)
    INSERT INTO dbo.Learner (Learner_ID,Learner_Name,Email,Age,City)
    VALUES (107,'Nila K','nila@example.com',22,'Erode');

-- INNER JOIN: learners and their batches
SELECT l.Learner_ID, l.Learner_Name, b.Batch_Name
FROM dbo.Learner l
INNER JOIN dbo.Enrollment e ON l.Learner_ID = e.Learner_ID
INNER JOIN dbo.Batch b ON e.Batch_ID = b.Batch_ID;

-- LEFT JOIN: include courses with no batch
SELECT c.Course_ID, c.Course_Name, b.Batch_Name
FROM dbo.Course c
LEFT JOIN dbo.Batch b ON c.Course_ID = b.Course_ID;

-- Multiple JOINs: learner, course, batch and trainer
SELECT l.Learner_Name, c.Course_Name, b.Batch_Name, t.Trainer_Name
FROM dbo.Enrollment e
JOIN dbo.Learner l ON e.Learner_ID = l.Learner_ID
JOIN dbo.Batch b ON e.Batch_ID = b.Batch_ID
JOIN dbo.Course c ON b.Course_ID = c.Course_ID
JOIN dbo.Trainer t ON b.Trainer_ID = t.Trainer_ID
ORDER BY l.Learner_Name;

-- Attendance report
SELECT l.Learner_Name, a.Attendance_Date, a.Status
FROM dbo.Attendance a
JOIN dbo.Enrollment e ON a.Enrollment_ID = e.Enrollment_ID
JOIN dbo.Learner l ON e.Learner_ID = l.Learner_ID
ORDER BY a.Attendance_Date, l.Learner_Name;
GO
